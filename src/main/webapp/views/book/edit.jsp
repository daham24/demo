<%-- views/book/edit.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Edit Book — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-2xl mx-auto px-6 py-10">

    <%-- Breadcrumb --%>
    <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
        <a href="${pageContext.request.contextPath}/books/list" class="hover:text-gray-900 transition-colors">Books</a>
        <span>/</span>
        <span class="text-gray-900 font-medium">Edit Book</span>
    </div>

    <div class="bg-white rounded-2xl border border-gray-100 p-8">
        <h1 class="text-xl font-semibold text-gray-900 mb-1">Edit Book</h1>
        <p class="text-sm text-gray-500 mb-8">Update the details for <strong>${book.title}</strong>.</p>

        <form action="${pageContext.request.contextPath}/books/edit" method="post">

            <%-- Hidden ID --%>
            <input type="hidden" name="bookId" value="${book.bookId}"/>
            <input type="hidden" name="type"   value="${book.type}"/>

            <%-- Type badge (read-only on edit) --%>
            <div class="mb-6">
                <label class="block text-sm font-medium text-gray-700 mb-2">Book Type</label>
                <span class="inline-flex items-center px-3 py-1.5 rounded-lg text-sm font-medium
                        ${book.type == 'ebook' ? 'bg-indigo-50 text-indigo-700' : 'bg-emerald-50 text-emerald-700'}">
                    ${book.type == 'ebook' ? 'eBook' : 'Printed Book'}
                </span>
            </div>

            <%-- Common Fields --%>
            <div class="grid grid-cols-2 gap-4 mb-4">
                <div class="col-span-2">
                    <label class="block text-sm font-medium text-gray-700 mb-1">Title <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="title" required value="${book.title}"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Author <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="author" required value="${book.author}"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Genre <span class="text-red-500">*</span></label>
                    <label>
                        <select name="genre" required
                                class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 bg-white">
                            <c:forEach var="g" items="${['Fiction','Non-Fiction','Science','Technology','History','Biography','Self-Help','Fantasy','Mystery']}">
                                <option value="${g}" ${book.genre == g ? 'selected' : ''}>${g}</option>
                            </c:forEach>
                        </select>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">ISBN <span class="text-red-500">*</span></label>
                    <label>
                        <input type="text" name="isbn" required value="${book.isbn}"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </label>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Quantity <span class="text-red-500">*</span></label>
                    <label>
                        <input type="number" name="quantity" required min="0" value="${book.quantity}"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </label>
                </div>
            </div>

            <%-- Printed-specific fields --%>
            <c:if test="${book.type == 'printed'}">
                <div class="grid grid-cols-2 gap-4 mb-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Shelf Location</label>
                        <label>
                            <input type="text" name="shelfLocation" value="${book.shelfLocation}"
                                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                        </label>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Page Count</label>
                        <label>
                            <input type="number" name="pageCount" min="1" value="${book.pageCount}"
                                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                        </label>
                    </div>
                </div>
            </c:if>

            <%-- eBook-specific fields --%>
            <c:if test="${book.type == 'ebook'}">
                <div class="grid grid-cols-2 gap-4 mb-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">File Format</label>
                        <label>
                            <select name="fileFormat"
                                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 bg-white">
                                <option value="PDF"  ${book.fileFormat == 'PDF'  ? 'selected' : ''}>PDF</option>
                                <option value="EPUB" ${book.fileFormat == 'EPUB' ? 'selected' : ''}>EPUB</option>
                                <option value="MOBI" ${book.fileFormat == 'MOBI' ? 'selected' : ''}>MOBI</option>
                            </select>
                        </label>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Download URL</label>
                        <input type="text" name="downloadUrl" value="${book.downloadUrl}"
                               class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>
                </div>
            </c:if>

            <%-- Actions --%>
            <div class="flex items-center gap-3 pt-4 border-t border-gray-100 mt-6">
                <button type="submit"
                        class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
                    Save Changes
                </button>
                <a href="${pageContext.request.contextPath}/books/list"
                   class="px-6 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
