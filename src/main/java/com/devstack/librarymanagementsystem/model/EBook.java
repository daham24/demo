package com.devstack.librarymanagementsystem.model;

public class EBook extends Book{
    private String fileFormat;
    private String downloadUrl;

    public EBook() {
        super();
        setType("ebook");
    }

    public EBook(String bookId, String title, String author, String genre,
                 String isbn, int quantity, String fileFormat, String downloadUrl) {
        super(bookId, title, author, genre, isbn, quantity, "ebook");
        this.fileFormat = fileFormat;
        this.downloadUrl = downloadUrl;
    }

    public String getFileFormat() {
        return fileFormat;
    }

    public void setFileFormat(String fileFormat) {
        this.fileFormat = fileFormat;
    }

    public String getDownloadUrl() {
        return downloadUrl;
    }

    public void setDownloadUrl(String downloadUrl) {
        this.downloadUrl = downloadUrl;
    }

    // Polymorphism — different display for eBook
    @Override
    public String displayInfo() {
        return "eBook: " + getTitle() + " by " + getAuthor()
                + " [" + fileFormat + "] — Download: " + downloadUrl;
    }

    @Override
    public String getTypeLabel() {
        return "eBook (" + fileFormat + ")";
    }

    // Extends base toFileString with extra ebook fields
    @Override
    public String toFileString() {
        return super.toFileString() + "|" + fileFormat + "|" + downloadUrl;
    }
}
