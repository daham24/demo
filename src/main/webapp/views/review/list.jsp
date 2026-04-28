<%-- views/review/list.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Reviews — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-7xl mx-auto px-6 py-8">

  <div class="flex items-center justify-between mb-8">
    <div>
      <h1 class="text-2xl font-semibold text-gray-900">Review Moderation</h1>
      <p class="text-sm text-gray-500 mt-1">Manage all user reviews — admin panel</p>
    </div>
  </div>

  <%-- Table --%>
  <div class="bg-white rounded-xl border border-gray-100 overflow-hidden">
    <table class="w-full">
      <thead>
      <tr class="border-b border-gray-100 bg-gray-50">
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Review ID</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Book ID</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">User</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Rating</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Comment</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Type</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Status</th>
        <th class="text-left px-5 py-3 text-xs font-medium text-gray-500 uppercase tracking-wide">Actions</th>
      </tr>
      </thead>
      <tbody class="divide-y divide-gray-50">
      <c:choose>
        <c:when test="${empty reviews}">
          <tr>
            <td colspan="8" class="text-center py-16 text-gray-400">
              <svg class="w-10 h-10 mx-auto mb-3 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                      d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"></path>
              </svg>
              <p class="text-sm">No reviews yet</p>
            </td>
          </tr>
        </c:when>
        <c:otherwise>
          <c:forEach var="review" items="${reviews}">
            <tr class="hover:bg-gray-50 transition-colors">
              <td class="px-5 py-4 text-xs text-gray-400 font-mono">${review.reviewId}</td>
              <td class="px-5 py-4 text-xs text-gray-500 font-mono">${review.bookId}</td>
              <td class="px-5 py-4 text-sm text-gray-700 font-medium">${review.username}</td>
              <td class="px-5 py-4">
                <span class="text-amber-500 text-sm">${review.starRating}</span>
              </td>
              <td class="px-5 py-4 text-sm text-gray-600 max-w-xs truncate">${review.comment}</td>
              <td class="px-5 py-4">
                                        <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium
                                            ${review.type == 'verified' ? 'bg-emerald-50 text-emerald-700' : 'bg-gray-100 text-gray-600'}">
                                            ${review.type == 'verified' ? '✔ Verified' : 'Public'}
                                        </span>
              </td>
              <td class="px-5 py-4">
                                        <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium
                                            ${review.status == 'active' ? 'bg-green-50 text-green-700' : 'bg-red-50 text-red-600'}">
                                            ${review.status}
                                        </span>
              </td>
              <td class="px-5 py-4">
                <div class="flex items-center gap-3">
                  <c:if test="${review.status == 'active'}">
                    <a href="${pageContext.request.contextPath}/reviews/remove?id=${review.reviewId}"
                       onclick="return confirm('Remove this review?')"
                       class="text-sm text-amber-600 hover:text-amber-800 font-medium transition-colors">
                      Remove
                    </a>
                  </c:if>
                  <a href="${pageContext.request.contextPath}/reviews/delete?id=${review.reviewId}"
                     onclick="return confirm('Permanently delete this review?')"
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
