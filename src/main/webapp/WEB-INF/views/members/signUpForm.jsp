<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="utf-8" />
    <title>Sign Up</title>
    <link rel="stylesheet" href="resources/css/globals.css" />
    <link rel="stylesheet" href="resources/css/styleguide.css" />
    <link rel="stylesheet" href="resources/css/style.css" />
    <script>
      function sendVerificationCode() {
        const email = document.getElementById('email').value;
        if (!email) {
          alert('이메일을 입력해주세요.');
          return;
        }
        alert('인증번호가 전송되었습니다.');
      }

      function verifyCode() {
        const code = document.getElementById('verification-code').value;
        if (!code) {
          alert('인증번호를 입력해주세요.');
          return;
        }
        
        // 테스트용 인증번호: 0000
        if (code === '0000') {
          alert('인증번호가 확인되었습니다.');
        } else {
          alert('인증번호가 올바르지 않습니다.');
        }
      }

      function checkPasswordMatch() {
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirm-password').value;
        const matchMessage = document.getElementById('password-match-message');
        const matchText = document.getElementById('match-text');

        if (confirmPassword) {
          if (password === confirmPassword) {
            matchMessage.style.display = 'block';
            matchMessage.style.color = '#26a212';
            matchText.textContent = '비밀번호가 일치합니다';
          } else {
            matchMessage.style.display = 'block';
            matchMessage.style.color = '#ff3b30';
            matchText.textContent = '비밀번호가 불일치합니다';
          }
        } else {
          matchMessage.style.display = 'none';
        }
      }
    </script>
  </head>
  <body>
    <main class="box">
      <div class="group">
        <img
          class="rectangle"
          src="https://c.animaapp.com/mgof6cy3rFQqxX/img/rectangle-2756.png"
          alt="Decorative background"
        />
        <div class="frame">
          <div class="div">
            <img class="img" src="https://c.animaapp.com/mgof6cy3rFQqxX/img/frame-28984.svg" alt="Company logo" />
            <section class="sign-in-forms">
              <form class="sign-in-form-web" method="post" action="/signup" novalidate>
                <div class="frame-2">
                  <h1 class="element">Create your account</h1>
                  <div class="frame-3">
                    <div class="frame-4">
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Name</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="name"
                                    name="t_name"
                                    class="text-wrapper-2"
                                    placeholder="Enter your name"
                                    aria-label="Enter your name"
                                    required
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">ID</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="user-id"
                                    name="t_id"
                                    class="text-wrapper-2"
                                    placeholder="Enter your ID"
                                    aria-label="Enter your ID"
                                    required
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Email</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="email"
                                    id="email"
                                    name="t_email"
                                    class="text-wrapper-2"
                                    placeholder="Enter your email address"
                                    aria-label="Enter your email address"
                                    required
                                  />
                                </div>
                              </div>
                              <button type="button" class="verification-button" onclick="sendVerificationCode()">
                                <span class="verification-button-text">Send</span>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Verification Code</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="verification-code"
                                    name="verification-code"
                                    class="text-wrapper-2"
                                    placeholder="Enter verification code"
                                    aria-label="Enter verification code"
                                    required
                                  />
                                </div>
                              </div>
                              <button type="button" class="verification-button" onclick="verifyCode()">
                                <span class="verification-button-text">Verify</span>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Password</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="password"
                                    id="password"
                                    name="t_pw"
                                    class="text-wrapper-2"
                                    placeholder="Enter password"
                                    aria-label="Enter password"
                                    required
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Confirm Password</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="password"
                                    id="confirm-password"
                                    name="confirm-password"
                                    class="text-wrapper-2"
                                    placeholder="Confirm password"
                                    aria-label="Confirm password"
                                    required
                                    oninput="checkPasswordMatch()"
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                          <div id="password-match-message" style="padding: 0 1rem; margin-top: 0.25rem; font-size: 0.75rem; display: none;">
                            <span id="match-text"></span>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Language</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <select
                                    id="language"
                                    name="t_country"
                                    class="text-wrapper-2"
                                    aria-label="Select your language"
                                    required
                                    style="cursor: pointer;"
                                  >
                                    <option value="" disabled selected>Select your language</option>
                                    <option value="ko">한국어 (Korean)</option>
                                    <option value="en">English</option>
                                    <option value="ja">日本語 (Japanese)</option>
                                    <option value="zh">中文 (Chinese)</option>
                                    <option value="es">Español (Spanish)</option>
                                    <option value="fr">Français (French)</option>
                                    <option value="de">Deutsch (German)</option>
                                    <option value="pt">Português (Portuguese)</option>
                                    <option value="ru">Русский (Russian)</option>
                                    <option value="ar">العربية (Arabic)</option>
                                  </select>
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    <div class="frame-7"></div>
                  </div>
                </div>
                <button type="submit" class="primary-button">
                  <span class="dis">Sign Up</span>
                </button>
              </form>
              <div class="sign-up-offer">
                <span class="description-4">Already have an account?</span>
                <a href="/membersLoginForm" class="description-5" style="color: #007AFF !important;">Sign in now</a>
              </div>
            </section>
          </div>
        </div>
      </div>
    </main>
  </body>
</html>
