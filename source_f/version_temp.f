      subroutine tsnver()
c print the version and stop. make puts in the line from the file
c VERSION at the top of the source tree (at most 64 characters)
      write(istdout(),'(a)')
     ."TISEANVERSION"
      stop
      end
