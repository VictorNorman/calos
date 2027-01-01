'''Devices that interact with the CPU: I/O ports, timer, etc.'''

import threading
import time

class TimerController(threading.Thread):
    '''This controller controls a timer device that interrupts the
    CPU whenever the timer runs down to 0.  A countdown value of -1
    means the timer is not running.
    '''
    NOT_RUNNING = -1

    def __init__(self, cpu, dev_id, delay, debug=False):
        # Daemon thread: don't keep the program alive after the monitor exits.
        threading.Thread.__init__(self, daemon=True)
        self._cpu = cpu
        # Seconds between ticks.
        self._delay = delay

        # Bus address identifier: used to indicate to the CPU
        # what device has raised an interrupt.
        self._dev_id = dev_id
        self._countdown = self.NOT_RUNNING
        # mutex lock to protect setting/getting the countdown.
        self._mutex = threading.Lock()

        self._debug = debug
        if self._debug: print("TimerController created!")

    def set_countdown(self, val):
        '''Set the number of cycles until the timer fires.
        '''
        with self._mutex:
            self._countdown = val
        if self._debug: print("Timer: set countdown to", self._countdown)

    def set_debug(self, debug):
        self._debug = debug

    def run(self):
        '''When running, count down from _countdown to 0, and then
        raise an interrupt.  When not running, periodically see if
        the countdown value has been set -- enabling the timer again.
        countdown value of -1 indicates the timer is not running.
        '''

        if self._debug: print("TimerController: running!")
        while True:
            # Hold the lock for the whole read-modify-write, so that a
            # call to set_countdown() cannot be overwritten.
            with self._mutex:
                if self._countdown > 0:
                    self._countdown -= 1
                expired = self._countdown == 0
                if expired:
                    # Don't generate another interrupt until the timer
                    # is reset.
                    self._countdown = self.NOT_RUNNING

            # Raise the interrupt only after releasing _mutex.
            if expired:
                self._cpu.take_interrupt_mutex()
                self._cpu.add_interrupt_addr(self._dev_id)
                self._cpu.set_interrupt(True)
                self._cpu.release_interrupt_mutex()

            time.sleep(self._delay)

