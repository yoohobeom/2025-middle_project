<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="utf-8" />
    <meta name="description" content="Chat application interface" />
    <title>Chat Application</title>
    <link rel="stylesheet" href="resources/maincss/globals.css" />
    <link rel="stylesheet" href="resources/maincss/style.css" />
  </head>
  <body>
    <div class="box">
      <button type="button" class="open-sidebar-button" aria-label="Open sidebar">
        <img
          src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
          alt=""
          aria-hidden="true"
        />
      </button>
      <div class="group">
        <div class="div">
              <div class="rectangle"></div>
              <nav class="list-menu" aria-label="Primary navigation">
                <button type="button" class="list-menu-button" onclick="location.href='goToHome'">
                  <img
                    class="message-question"
                    src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1.svg"
                    alt=""
                    aria-hidden="true"
                  />
                  <span class="text-wrapper">New Chat</span>
                </button>
              </nav>
              <nav class="list-menu-2" aria-label="Secondary navigation">
                <button type="button" class="list-menu-button-2">
                  <img
                    class="element-square"
                    src="https://c.animaapp.com/mgoqf50tgKocfE/img/3d-square-1.svg"
                    alt=""
                    aria-hidden="true"
                  />
                  <span class="text-wrapper-2">Bookmark</span>
                </button>
              </nav>
              <nav class="list-menu-3" aria-label="Tertiary navigation">
                <button type="button" class="list-menu-button-3" onclick="location.href='goMypageHelp'">
                  <img
                    class="message-question"
                    src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1-1.svg"
                    alt=""
                    aria-hidden="true"
                  />
                  <span class="text-wrapper-3">Help</span>
                </button>
              </nav>
              <div class="profile-divider" aria-hidden="true"></div>
              <div class="ellipse" aria-hidden="true"></div>
              <div class="group-2">
                <div class="text-wrapper-4">도영</div>
                <div class="text-wrapper-5">브라질산</div>
              </div>
              <button type="button" class="chevron-down-button" aria-label="Expand user menu" onclick="location.href='goMypage'">
                <img
                  class="chevron-down"
                  src="https://c.animaapp.com/mgoqf50tgKocfE/img/chevron-down-2.svg"
                  alt=""
                  aria-hidden="true"
                />
              </button>
              <header class="group-3">
                <img
                  class="setting"
                  src="https://c.animaapp.com/mgoqf50tgKocfE/img/setting-1.svg"
                  alt=""
                  aria-hidden="true"
                />
                <h1 class="text-wrapper-6">Welcome</h1>
              </header>
              <button type="button" class="layout-right-button" aria-label="Toggle layout">
                <img
                  class="layout-right"
                  src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
                  alt=""
                  aria-hidden="true"
                />
              </button>
          <div class="vector" aria-hidden="true"></div>
          <div class="div-wrapper"><h2 class="text-wrapper-7">Chating</h2></div>
          <div class="sidebar-chat-section">
            <div class="sidebar-chat-content">
              <div class="chat-item">
                <div class="chat-item-text">안녕하세요! 무엇을 도와드릴까요?</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">프로젝트 진행 상황 공유드립니다</div>
              </div>
              <div class="chat-item active">
                <div class="chat-item-text">회의 일정 확인 부탁드립니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">디자인 시안 검토 완료했습니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">코드 리뷰 요청드립니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">버그 수정 완료했습니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">새로운 기능 제안드립니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">테스트 결과 공유합니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">문서 업데이트 완료</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">배포 일정 조율 필요합니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">API 연동 테스트 중입니다</div>
              </div>
              <div class="chat-item">
                <div class="chat-item-text">UI 개선 작업 시작했습니다</div>
              </div>
            </div>
          </div>


        </div>
        <div class="main-content">
          <div class="chat-messages-section">
            <div class="chat-messages-container" id="chatMessages">
              <div class="welcome-message">
                <img 
                  class="welcome-image" 
                  src="https://c.animaapp.com/mgoqf50tgKocfE/img/rectangle-2757.svg" 
                  alt="Welcome"
                />
                <p class="welcome-text">메시지를 입력하여 대화를 시작하세요</p>
              </div>
            </div>
          </div>
        </div>

        <div class="bottom-bar">
          <div class="input-container">
            <input 
              type="text" 
              class="message-input" 
              placeholder="Type your message..."
              aria-label="Type message"
            />
            <button type="button" class="send-button" aria-label="Send message">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M12 5L12 19M12 5L7 10M12 5L17 10" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </button>
          </div>
        </div>

        <aside class="right">
          <button type="button" class="notifications" aria-label="Notifications">
            <span class="badge" aria-label="1 new notification"></span>
          </button>
          <div class="calender">
            <img class="icon" src="https://c.animaapp.com/mgoqf50tgKocfE/img/icon-1.svg" alt="" aria-hidden="true" />
            <time class="text-wrapper-8" datetime="2022-05-19">19 May 2022</time>
          </div>
          <button type="button" class="profile-button" aria-label="User profile" onclick="location.href='membersLoginForm'">
            <img class="profile" src="https://c.animaapp.com/mgoqf50tgKocfE/img/profile.png" alt="User profile" />
          </button>
        </aside>
        <div class="ellipse-2" aria-hidden="true"></div>
        <img class="vector-3" src="https://c.animaapp.com/mgoqf50tgKocfE/img/vector-2.svg" alt="" role="presentation" />
        <img class="group-4" src="https://c.animaapp.com/mgoqf50tgKocfE/img/group.png" alt="" role="presentation" />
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

      // Chat functionality
      function getCurrentTime() {
        const now = new Date();
        return now.toLocaleTimeString('ko-KR', { hour: '2-digit', minute: '2-digit' });
      }

      function removeWelcomeMessage() {
        const welcomeMessage = chatMessages.querySelector('.welcome-message');
        if (welcomeMessage) {
          welcomeMessage.remove();
        }
      }

      function addMessage(text, isUser) {
    	  removeWelcomeMessage();

    	  const messageDiv = document.createElement('div');
    	  messageDiv.classList.add('message-bubble');

    	  if (isUser) {
    	    messageDiv.classList.add('user');
    	  } else {
    	    messageDiv.classList.add('assistant');
    	  }

    	  const textDiv = document.createElement('div');
    	  textDiv.className = 'message-text';
    	  textDiv.textContent = text;

    	  messageDiv.appendChild(textDiv);
    	  chatMessages.appendChild(messageDiv);

    	  chatMessages.parentElement.scrollTop = chatMessages.parentElement.scrollHeight;
    	}

      function showTypingIndicator() {
        const typingDiv = document.createElement('div');
        typingDiv.className = 'typing-indicator';
        typingDiv.id = 'typingIndicator';
        
        const textDiv = document.createElement('div');
        textDiv.className = 'message-text';
        
        for (let i = 0; i < 3; i++) {
          const dot = document.createElement('div');
          dot.className = 'typing-dot';
          textDiv.appendChild(dot);
        }
        
        typingDiv.appendChild(textDiv);
        
        chatMessages.appendChild(typingDiv);
        chatMessages.parentElement.scrollTop = chatMessages.parentElement.scrollHeight;
      }

      function removeTypingIndicator() {
        const typingIndicator = document.getElementById('typingIndicator');
        if (typingIndicator) {
          typingIndicator.remove();
        }
      }

      function getAIResponse(userMessage) {
        const responses = [
          "안녕하세요! 무엇을 도와드릴까요?",
          "좋은 질문이네요. 더 자세히 설명해 주시겠어요?",
          "이해했습니다. 다른 궁금한 점이 있으신가요?",
          "네, 도와드리겠습니다!",
          "흥미로운 주제네요. 계속 이야기해 주세요.",
          "그렇군요. 추가로 알려드릴 내용이 있습니다.",
          "완벽하게 이해했습니다. 다음 단계로 넘어가볼까요?",
          "좋은 생각입니다! 함께 진행해 보시죠."
        ];
        
        return responses[Math.floor(Math.random() * responses.length)];
      }

      function sendMessage() {
        const message = messageInput.value.trim();
        
        if (message === '') return;
        
        // Add user message
        addMessage(message, true);
        messageInput.value = '';
        
        // Show typing indicator
        showTypingIndicator();
        
        // Simulate AI response after 1-2 seconds
        setTimeout(() => {
          removeTypingIndicator();
          const response = getAIResponse(message);
          addMessage(response, false);
        }, 1000 + Math.random() * 1000);
      }

      // Send button click
      sendButton.addEventListener('click', sendMessage);

      // Enter key press
      messageInput.addEventListener('keypress', (e) => {
        if (e.key === 'Enter' && !e.shiftKey) {
          e.preventDefault();
          sendMessage();
        }
      });
    </script>
  </body>
</html>
