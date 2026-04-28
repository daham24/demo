<%-- views/book/list.jsp --%>
<%@ page import="com.devstack.librarymanagementsystem.model.Book" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Books — LibraryMS</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-7xl mx-auto px-6 py-8">

    <%-- Calculate stats before displaying --%>
    <c:set var="ebookCount" value="0" scope="page"/>
    <c:set var="printedCount" value="0" scope="page"/>
    <c:forEach var="b" items="${books}">
        <c:if test="${b.type == 'ebook'}">
            <c:set var="ebookCount" value="${ebookCount + 1}" scope="page"/>
        </c:if>
        <c:if test="${b.type != 'ebook'}">
            <c:set var="printedCount" value="${printedCount + 1}" scope="page"/>
        </c:if>
    </c:forEach>

    <%-- Header --%>
    <div class="flex items-center justify-between mb-8">
        <div>
            <h1 class="text-2xl font-semibold text-gray-900">Book Catalog</h1>
            <p class="text-sm text-gray-500 mt-1">Manage all books in the library</p>
        </div>
        <a href="${pageContext.request.contextPath}/books/add"
           class="inline-flex items-center gap-2 bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
            </svg>
            Add Book
        </a>
    </div>

    <%-- Search bar --%>
    <form action="${pageContext.request.contextPath}/books/search" method="get"
          class="flex gap-3 mb-6">
        <input type="text" name="keyword" placeholder="Search by title, author, genre or ISBN..."
               value="${keyword}"
               class="flex-1 px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent bg-white"/>
        <button type="submit"
                class="px-5 py-2.5 bg-white border border-gray-200 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors">
            Search
        </button>
        <a href="${pageContext.request.contextPath}/books/list"
           class="px-5 py-2.5 text-sm text-gray-500 hover:text-gray-700 transition-colors flex items-center">
            Clear
        </a>
    </form>

    <%-- Stats row --%>
    <div class="grid grid-cols-3 gap-4 mb-6">
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">Total Books</p>
            <p class="text-2xl font-semibold text-gray-900 mt-1">${books.size()}</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">eBooks</p>
            <p class="text-2xl font-semibold text-indigo-600 mt-1">${ebookCount}</p>
        </div>
        <div class="bg-white rounded-xl border border-gray-100 p-4">
            <p class="text-xs text-gray-500 uppercase tracking-wide font-medium">Printed Books</p>
            <p class="text-2xl font-semibold text-emerald-600 mt-1">${printedCount}</p>
        </div>
    </div>

    <%-- Table --%>
    <div class="bg-white rounded-xl border border-gray-100 overflow-hidden">
        <table class="w-full">
            <thead>
            <tr class="border-b border-gray-100 bg-gray-50">
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Book ID</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Title</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Author</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Genre</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Type</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Qty</th>
                <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Actions</th>
            </tr>
            </thead>
            <tbody class="divide-y divide-gray-50">
            <c:choose>
                <c:when test="${empty books}">
                    <tr>
                        <td colspan="7" class="text-center py-16 text-gray-400">
                            <svg class="w-10 h-10 mx-auto mb-3 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                                      d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.746 0 3.332.477 4.5 1.253v13C19.832 18.477 18.246 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                            </svg>
                            <p class="text-sm">No books found</p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="book" items="${books}">
                        <tr class="hover:bg-gray-50 transition-colors">
                                <%-- CHANGE: Use 'id' instead of 'bookId' if your Book class uses getId() --%>
                            <td class="px-5 py-4 text-xs text-gray-400 font-mono">${book.id}</td>
                            <td class="px-5 py-4">
                                <span class="font-medium text-gray-900 text-sm">${book.title}</span>
                                <p class="text-xs text-gray-400 mt-0.5">${book.isbn}</p>
                            </td>
                            <td class="px-5 py-4 text-sm text-gray-600">${book.author}</td>
                            <td class="px-5 py-4 text-sm text-gray-600">${book.genre}</td>
                            <td class="px-5 py-4">
                                <c:choose>
                                    <c:when test="${book.type == 'ebook'}">
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-indigo-50 text-indigo-700">
                                            eBook
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-emerald-50 text-emerald-700">
                                            Printed
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="px-5 py-4">
                                <span class="text-sm font-medium ${book.quantity > 0 ? 'text-gray-900' : 'text-red-500'}">
                                        ${book.quantity}
                                </span>
                            </td>
                            <td class="px-5 py-4">
                                <div class="flex items-center gap-3">
                                        <%-- CHANGE: Use 'id' instead of 'bookId' --%>
                                    <a href="${pageContext.request.contextPath}/books/edit?id=${book.id}"
                                       class="text-sm text-indigo-600 hover:text-indigo-800 font-medium transition-colors">
                                        Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/books/delete?id=${book.id}"
                                       onclick="return confirm('Delete \'${book.title}\'? This cannot be undone.')"
                                       class="text-sm text-red-500 hover:text-red-700 font-medium transition-colors">
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>