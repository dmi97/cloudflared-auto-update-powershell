
## Cloudflared tunnel agent auto update using PowerShell and TaskScheduler on Windows Server

Follow these steps to run the script every Sunday at 5 AM:

1. **Open Task Scheduler** → **Action** → **Create Task**.

2. **General Tab**:  
   - Name: `Update Cloudflared`  
   - Check: `Run whether user is logged on or not`  
   - Check: `Run with highest privileges`

3. **Triggers Tab**:  
   - Click **New**  
   - Begin the task: `On a schedule`  
   - Weekly → check `Sunday`  
   - Start: `05:00:00 AM`  
   - Click **OK**

4. **Actions Tab**:  
   - Click **New**  
   - Action: `Start a program`  
   - Program/script: `powershell.exe`  
   - Add arguments:  
     ```
     -ExecutionPolicy Bypass -File "C:\Scripts\cloudflared-update.ps1"
     ```  
   - Click **OK**

5. **Conditions Tab** (optional):  
   - Uncheck `Start the task only if the computer is on AC power` if needed.

6. **Settings Tab**:  
   - Check: `Run task as soon as possible after a scheduled start is missed`  
   - Optional: `If the task fails, restart every 1 hour, up to 3 times`

7. **Save the task** and enter credentials if prompted.

### Notes

- Ensure the script path is absolute.  
- Task Scheduler logs execution output under the task’s **History** tab, you might need to enable it for it to start logging.  
- Running with highest privileges ensures the service can be restarted without permission issues.

Check: Run task as soon as possible after a scheduled start is missed

Optional: If the task fails, restart every 1 hour, up to 3 times

Click OK and enter credentials when prompted.
