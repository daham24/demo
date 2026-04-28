<%-- views/review/view.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Book Reviews — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-3xl mx-auto px-6 py-8">

  <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
    <a href="${pageContext.request.contextPath}/books/list" class="hover:text-gray-900 transition-colors">Books</a>
    <span>/</span>
    <span class="text-gray-900 font-medium">Reviews for ${bookId}</span>
  </div>

  <%-- Average Rating Card --%>
  <div class="bg-white rounded-2xl border border-gray-100 p-6 mb-6 flex items-center gap-6">
    <div class="text-center">
      <p class="text-4xl font-bold text-gray-900">${String.format("%.1f", avgRating)}</p>
      <p class="text-amber-400 text-lg mt-1">★★★★★</p>
      <p class="text-xs text-gray-400 mt-1">${reviews.size()} review(s)</p>
    </div>
    <div class="h-16 w-px bg-gray-100"></div>
    <div class="flex-1">
      <p class="text-sm text-gray-600 mb-3">Add your review for this book</p>
      <a href="${pageContext.request.contextPath}/reviews/submit?bookId=${bookId}"
         class="inline-flex items-center gap-2 bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
        Write a Review
      </a>
    </div>
  </div>

  <%-- Reviews List --%>
  <c:choose>
    <c:when test="${empty reviews}">
      <div class="text-center py-16 bg-white rounded-2xl border border-gray-100">
        <p class="text-gray-400 text-sm">No reviews yet. Be the first to review!</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="space-y-4">
        <c:forEach var="review" items="${reviews}">
          <div class="bg-white rounded-xl border border-gray-100 p-6">
            <div class="flex items-start justify-between mb-3">
              <div class="flex items-center gap-3">
                <div class="w-9 h-9 rounded-full bg-indigo-100 flex items-center justify-center text-xs font-semibold text-indigo-700">
                    ${review.username.substring(0,1).toUpperCase()}
                </div>
                <div>
                  <p class="text-sm font-semibold text-gray-900">${review.username}</p>
                  <p class="text-xs text-gray-400">${review.date}</p>
                </div>
              </div>
              <div class="flex items-center gap-2">
                <span class="text-amber-400 text-sm">${review.starRating}</span>
                <span class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium
                                        ${review.type == 'verified' ? 'bg-emerald-50 text-emerald-700' : 'bg-gray-100 text-gray-500'}">
                    ${review.type == 'verified' ? '✔ Verified' : 'Public'}
                </span>
              </div>
            </div>
            <p class="text-sm text-gray-700 leading-relaxed">${review.comment}</p>

              <%-- Edit/Delete for own review --%>
            <div class="flex items-center gap-3 mt-4 pt-4 border-t border-gray-50">
              <a href="${pageContext.request.contextPath}/reviews/edit?id=${review.reviewId}"
                 class="text-xs text-indigo-600 hover:text-indigo-800 font-medium transition-colors">
                Edit
              </a>
              <a href="${pageContext.request.contextPath}/reviews/delete?id=${review.reviewId}"
                 onclick="return confirm('Delete this review?')"
                 class="text-xs text-red-500 hover:text-red-700 font-medium transition-colors">
                Delete
              </a>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>
