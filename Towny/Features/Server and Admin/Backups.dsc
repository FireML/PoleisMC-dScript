# Handles one half of the backup process. The other half happens in a shell script.

Backups_Handler:
    type: world
    debug: false
    events:
        on system time 06:30:
        - execute as_server "save-all"
        - execute as_server "save-off"
        - ~yaml create id:save-file
        - ~yaml id:save-file set my.key:HelloWorld
        - ~yaml id:save-file savefile:../../serverBackup.yml
        - ~yaml unload id:save-file
        - waituntil max:3h rate:15s <util.has_file[../../serverBackup.yml].not>
        - execute as_server "save-all"
        - execute as_server "save-on"