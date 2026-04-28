<%-- views/author/list.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Authors — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-7xl mx-auto px-6 py-8">

  <%-- Header --%>
  <div class="flex items-center justify-between mb-8">
    <div>
      <h1 class="text-2xl font-semibold text-gray-900">Authors</h1>
      <p class="text-sm text-gray-500 mt-1">Manage library authors</p>
    </div>
    <a href="${pageContext.request.contextPath}/authors/register"
       class="inline-flex items-center gap-2 bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
      </svg>
      Add Author
    </a>
  </div>

  <%-- Search --%>
  <form action="${pageContext.request.contextPath}/authors/search" method="get"
        class="flex gap-3 mb-6">
    <input type="text" name="keyword" placeholder="Search by name, email or books..."
           value="${keyword}"
           class="flex-1 px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 bg-white"/>
    <button type="submit"
            class="px-5 py-2.5 bg-white border border-gray-200 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors">
      Search
    </button>
    <a href="${pageContext.request.contextPath}/authors/list"
       class="px-5 py-2.5 text-sm text-gray-500 hover:text-gray-700 flex items-center transition-colors">
      Clear
    </a>
  </form>

  <%-- Author Cards Grid --%>
  <c:choose>
    <c:when test="${empty authors}">
      <div class="text-center py-20 bg-white rounded-2xl border border-gray-100">
        <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"></path>
        </svg>
        <p class="text-gray-400 text-sm">No authors found</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        <c:forEach var="author" items="${authors}">
          <div class="bg-white rounded-xl border border-gray-100 p-6 hover:shadow-sm transition-shadow">

              <%-- Avatar + name --%>
            <div class="flex items-start justify-between mb-4">
              <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-full flex items-center justify-center font-semibold text-sm
                                        ${author.type == 'guest' ? 'bg-amber-100 text-amber-700' : 'bg-indigo-100 text-indigo-700'}">
                    ${author.name.substring(0,1).toUpperCase()}
                </div>
                <div>
                  <h3 class="font-semibold text-gray-900 text-sm">${author.name}</h3>
                  <p class="text-xs text-gray-400">${author.email}</p>
                </div>
              </div>
              <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium
                                    ${author.type == 'guest' ? 'bg-amber-50 text-amber-700' : 'bg-indigo-50 text-indigo-700'}">
                  ${author.typeLabel}
              </span>
            </div>

              <%-- Bio --%>
            <p class="text-xs text-gray-500 leading-relaxed mb-4 line-clamp-2">${author.bio}</p>

              <%-- Books --%>
            <div class="mb-4">
              <p class="text-xs text-gray-400 font-medium mb-1">Books Written</p>
              <p class="text-xs text-gray-700">${author.booksWritten.replace(':', ', ')}</p>
            </div>

              <%-- Actions --%>
            <div class="flex items-center gap-3 pt-4 border-t border-gray-50">
              <a href="${pageContext.request.contextPath}/authors/edit?id=${author.authorId}"
                 class="text-sm text-indigo-600 hover:text-indigo-800 font-medium transition-colors">
                Edit
              </a>
              <a href="${pageContext.request.contextPath}/authors/delete?id=${author.authorId}"
                 onclick="return confirm('Delete ${author.name}?')"
                 class="text-sm text-red-500 hover:text-red-700 font-medium transition-colors">
                Delete
              </a>
              <span class="ml-auto text-xs text-gray-400 font-mono">${author.authorId}</span>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>
