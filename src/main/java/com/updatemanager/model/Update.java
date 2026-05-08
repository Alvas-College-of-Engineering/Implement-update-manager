package com.updatemanager.model;

/**
 * Update.java - Model class representing a software update.
 * Maps to the 'updates' table in the database.
 */
public class Update {

    private int    updateId;
    private String version;
    private String updateName;
    private String description;
    private String releaseDate;
    private String fileSize;
    private String updateType;
    private String status;
    private String createdAt;

    public Update() {}

    public Update(int updateId, String version, String updateName, String description,
                  String releaseDate, String fileSize, String updateType, String status) {
        this.updateId    = updateId;
        this.version     = version;
        this.updateName  = updateName;
        this.description = description;
        this.releaseDate = releaseDate;
        this.fileSize    = fileSize;
        this.updateType  = updateType;
        this.status      = status;
    }

    public int    getUpdateId()                      { return updateId; }
    public void   setUpdateId(int updateId)          { this.updateId = updateId; }

    public String getVersion()                       { return version; }
    public void   setVersion(String version)         { this.version = version; }

    public String getUpdateName()                    { return updateName; }
    public void   setUpdateName(String updateName)   { this.updateName = updateName; }

    public String getDescription()                   { return description; }
    public void   setDescription(String description) { this.description = description; }

    public String getReleaseDate()                   { return releaseDate; }
    public void   setReleaseDate(String releaseDate) { this.releaseDate = releaseDate; }

    public String getFileSize()                      { return fileSize; }
    public void   setFileSize(String fileSize)       { this.fileSize = fileSize; }

    public String getUpdateType()                    { return updateType; }
    public void   setUpdateType(String updateType)   { this.updateType = updateType; }

    public String getStatus()                        { return status; }
    public void   setStatus(String status)           { this.status = status; }

    public String getCreatedAt()                     { return createdAt; }
    public void   setCreatedAt(String createdAt)     { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "Update{updateId=" + updateId + ", version='" + version + "', status='" + status + "'}";
    }
}
