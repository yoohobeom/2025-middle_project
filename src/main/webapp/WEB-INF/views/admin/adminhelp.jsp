<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta charset="utf-8" />
<meta name="description" content="Chat application interface" />
<title>Admin Help Page</title>
<link rel="stylesheet" href="resources/maincss/globals.css" />
<link rel="stylesheet" href="resources/maincss/style.css" />

<style>
	.cusTable {
		margin: 0 auto;
		margin-top: 30px;
		border-collapse: collapse;
		width: 100%;
		text-align: center;
		font-family: "Poppins", Helvetica;
		font-weight: 500;
		color: black;
		font-size: 20px;
	}
	
	thead {
		color: #babcc4;
	}
	
	.box .text-wrapper-300 {
		margin-left: 20px;
		margin-top: 25px;
		margin-bottom: 45px;
		width: 259.08px;
		height: 43.89px;
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #000000;
		font-size: 22px;
		letter-spacing: -0.22px;
		line-height: normal;
	}
	
	.box .text-wrapper-301 {
		margin-left: 20px;
		margin-top: 10px;
		width: 259.08px;
		height: 43.89px;
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #16c098;
		font-size: 15px;
		letter-spacing: -0.22px;
		line-height: normal;
	}
	
	body {
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #000000;
		margin: 0;
		display: flex;
	}
	
	.right {
		font-size: 23px;
	}
	
	.search-sort {
		display: flex;
		gap: 15px;
		margin-left: 70%;
	}
	
	.search-sort input, .search-sort select {
		padding: 8px;
		border: 1px solid #ccc;
		border-radius: 8px;
	}
	
	table {
		width: 100%;
		border-collapse: collapse;
		margin-top: 20px;
		font-size: 15px;
		font-weight: 100;
	}
	
	th, td {
		padding: 25px;
		text-align: left;
		border-bottom: 1px solid #eee;
	}
	
	.status-active {
		color: #008767;
		border: 1px solid #008767;
		background-color: #a6e7d8;
		padding: 6px 12px;
		font-size: 14px;
	}
	
	.status-inactive {
		color: #df0404;
		border: 1px solid #df0404;
		padding: 6px 12px;
		font-size: 14px;
		background-color: #ffc5c5;
	}
	
	.pagination {
		margin-top: 130px;
		text-align: center;
		margin-left: 0px;
		margin-right: 275px;
	}
	
	.pagination button {
		padding: 8px 12px;
		margin: 0 4px;
		border: 1px solid #ccc;
		background: white;
		cursor: pointer;
	}
	
 	.pagination button.active {
		background: #38bdf8;
		color: white;
	}
	
	.footer {
		margin-left: 50px;
		color: #b5b7c0;
		font-size: 14px;
	}
</style>

</head>
<body>
	<div class="box">
		<button type="button" class="open-sidebar-button"
			aria-label="Open sidebar">
			<img src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
				alt="" aria-hidden="true" />
		</button>
		<div class="group">
			<div class="div">
				<div class="rectangle"></div>
				<nav class="list-menu" aria-label="Primary navigation">
					<button type="button" class="list-menu-button">
						<img class="message-question"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper">Dashboard</span>
					</button>
				</nav>
				<nav class="list-menu-2" aria-label="Secondary navigation">
					<button type="button" class="list-menu-button-2" onclick="location.href='goAdmin'">
						<img class="element-square"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/3d-square-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper-2">Customers</span>
					</button>
				</nav>
				<nav class="list-menu-3" aria-label="Tertiary navigation">
					<button type="button" class="list-menu-button-3" onclick="location.href='goAdminHelp'">
						<img class="message-question"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper-3">Help</span>
					</button>
				</nav>
				<div class="profile-divider" aria-hidden="true"></div>
				<div class="ellipse" aria-hidden="true"></div>
				<div class="group-2">
					<div class="text-wrapper-4">Admin</div>
					<div class="text-wrapper-5">Project Manager</div>
				</div>
				<button type="button" class="chevron-down-button"
					aria-label="Expand user menu">
					<img class="chevron-down"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/chevron-down-2.svg"
						alt="" aria-hidden="true" />
				</button>
				<header class="group-3">
					<img class="setting"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/setting-1.svg"
						alt="" aria-hidden="true" />
					<h1 class="text-wrapper-6"><a href="/goMypage">Admin</a></h1>
				</header>
				<button type="button" class="layout-right-button"
					aria-label="Toggle layout">
					<img class="layout-right"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
						alt="" aria-hidden="true" />
				</button>
				<div class="vector" aria-hidden="true"></div>
			</div>
			<!-- Main Content -->
			<div class="main-content">

				<div class="text-wrapper-300">Help</div>
				<table>
					<thead>
						<tr>
							<th>Customer Name</th>
							<th>Id</th>
							<th>Title</th>
							<th>Content</th>
							<th>Country</th>
							<th>Status</th>
						</tr>
					</thead>
					<tbody>
						<c:choose>
							<c:when test="${empty list}">
								<tr><td colspan="6"><h3>회원이 없습니다</h3></td></tr>
							</c:when>
							<c:otherwise>
								<c:forEach var="k" items="${list}">
									<tr>
										<td>${k.t_name}</td>
										<td>${k.t_id}</td>
										<td>${k.t_title}</td>
										<td>${k.t_content}</td>
										<td>${k.t_country}</td>
										<td>
											<c:if test="${k.t_status == 1}">
												<span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span>
											</c:if>
											<c:if test="${k.t_status == 0}">
												<span class="status-inactive">&nbsp;Inactive</span>
											</c:if>
										</td>
									</tr>
								</c:forEach>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>

				<div class="pagination">
					<ol class="paging">
						<!-- 이전 -->
						<c:choose>
							<c:when test="${paging.beginBlock -1 >= paging.nowPage || paging.nowPage == 1}">
							  <li class="disable">&lt;</li>
							</c:when>
							<c:otherwise>
											<!-- /goAdminHelp?cPage= 현재페이지 번호 전달 -->
							   <li><a href="/goAdminHelp?cPage=${paging.nowPage - 1 }">&lt;</a></li>
							</c:otherwise>
						</c:choose>
						<!-- 페이지번호 -->
						<c:forEach begin="${paging.beginBlock }" end="${paging.endBlock }" step="1" var="k">
							<!-- 현재페이지와 아닌 페이지  -->
							<c:choose>
								<c:when test="${k == paging.nowPage }">
									<li class="now">${k}</li>
								</c:when>
								<c:otherwise>
												<!-- /goAdminHelp?cPage= 현재페이지 번호 전달 -->
									<li><a href="/goAdminHelp?cPage=${k}">${k }</a></li>
								</c:otherwise>
							</c:choose>
						</c:forEach>
						<!-- 다음 -->
						<c:choose>
							<c:when test="${ paging.nowPage >= paging.totalPage }">
							  <li class="disable">&gt;</li>
							</c:when>
							<c:otherwise>
											<!-- /goAdminHelp?cPage= 현재페이지 번호 전달 -->
							   <li><a href="/goAdminHelp?cPage=${paging.nowPage + 1 }">&gt;</a></li>
							</c:otherwise>
						</c:choose>
						</ol>
				</div>

				<div class="footer">Showing data 1 to 8 of 256K entries</div>
			</div>
			<aside class="right">
				<div>Hello Admin👋</div>


				<button type="button" class="notifications"
					aria-label="Notifications">
					<span class="badge" aria-label="1 new notification"></span>
				</button>
				<div class="calender">
					<img class="icon"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/icon-1.svg" alt=""
						aria-hidden="true" />
					<time class="text-wrapper-8" datetime="2022-05-19">19 May
						2022</time>
				</div>
				<button type="button" class="profile-button"
					aria-label="User profile">
					<img class="profile"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/profile.png"
						alt="User profile" />
				</button>
			</aside>
			<div class="ellipse-2" aria-hidden="true"></div>
			<img class="vector-3"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/vector-2.svg" alt=""
				role="presentation" /> <img class="group-4"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/group.png" alt=""
				role="presentation" />

		</div>
	</div>
	<script>
      const sidebar = document.querySelector('.box .div');
      const toggleButton = document.querySelector('.layout-right-button');
      const openButton = document.querySelector('.open-sidebar-button');
      const mainContent = document.querySelector('.main-content');
      const bottomBar = document.querySelector('.bottom-bar');
      const messageInput = document.querySelector('.message-input');
      const sendButton = document.querySelector('.send-button');
      const chatMessages = document.getElementById('chatMessages');
      let isSidebarOpen = true;

      // Sidebar toggle functionality
      toggleButton.addEventListener('click', () => {
        if (isSidebarOpen) {
          sidebar.style.transform = 'translateX(-260px)';
          openButton.classList.add('visible');
          mainContent.style.left = '0';
          bottomBar.style.left = '0';
          isSidebarOpen = false;
        } else {
          sidebar.style.transform = 'translateX(0)';
          openButton.classList.remove('visible');
          mainContent.style.left = '260px';
          bottomBar.style.left = '260px';
          isSidebarOpen = true;
        }
      });

      openButton.addEventListener('click', () => {
        sidebar.style.transform = 'translateX(0)';
        openButton.classList.remove('visible');
        mainContent.style.left = '260px';
        bottomBar.style.left = '260px';
        isSidebarOpen = true;
      });

    </script>
</body>
</html>