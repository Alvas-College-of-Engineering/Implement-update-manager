package com.updatemanager.model;

/**
 * InstalledUpdate.java - Model class representing an installed update record.
 * Maps to the 'installed_updates' table in the database.
 */
public class InstalledUpdate {

    private int    installId;
    private int    updateId;
    private String version;
    private String installDate;
    private String installationStatus;
    private String installedBy;

    // Joined fields from updates table
    private String updateName;
    private String updateType;
    private String fileSize;

    public InstalledUpdate() {}

    public InstalledUpdate(int installId, int updateId, String version,
                           String installDate, String installationStatus, String installedBy) {
        this.installId          = installId;
        this.updateId           = updateId;
        this.version            = version;
        this.installDate        = installDate;
        this.installationStatus = installationStatus;
        this.installedBy        = installedBy;
    }

    public int    getInstallId()                              { return installId; }
    public void   setInstallId(int installId)                 { this.installId = installId; }

    public int    getUpdateId()                               { return updateId; }
    public void   setUpdateId(int updateId)                   { this.updateId = updateId; }

    public String getVersion()                                { return version; }
    public void   setVersion(String version)                  { this.version = version; }

    public String getInstallDate()                            { return installDate; }
    public void   setInstallDate(String installDate)          { this.installDate = installDate; }

    public String getInstallationStatus()                     { return installationStatus; }
    public void   setInstallationStatus(String status)        { this.installationStatus = status; }

    public String getInstalledBy()                            { return installedBy; }
    public void   setInstalledBy(String installedBy)          { this.installedBy = installedBy; }

    public String getUpdateName()                             { return updateName; }
    public void   setUpdateName(String updateName)            { this.updateName = updateName; }

    public String getUpdateType()                             { return updateType; }
    public void   setUpdateType(String updateType)            { this.updateType = updateType; }

    public String getFileSize()                               { return fileSize; }
    public void   setFileSize(String fileSize)                { this.fileSize = fileSize; }

    @Override
    public String toString() {
        return "InstalledUpdate{installId=" + installId + ", version='" + version + "', status='" + installationStatus + "'}";
    }
}
