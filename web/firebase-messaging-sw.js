
importScripts("https://www.gstatic.com/firebasejs/9.1.3/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.1.3/firebase-messaging-compat.js");

// Your actual Firebase Web configuration
firebase.initializeApp({
  apiKey: "AIzaSyClsJSQ30fYlwK3QE1GmAaR2_rPntKCw5k",
  authDomain: "inclass15-987c0.firebaseapp.com",
  projectId: "inclass15-987c0",
  messagingSenderId: "546037732229",
  appId: "1:546037732229:web:862ac3bdafc09fb710aaec",
  storageBucket: "inclass15-987c0.firebasestorage.app",
  measurementId: "G-RGNF59YF4T"
});

// Initialize messaging
const messaging = firebase.messaging();

// Optional: Handle background messages
messaging.onBackgroundMessage((message) => {
  console.log("Received background message:", message);

  self.registration.showNotification(message.notification.title, {
    body: message.notification.body,
  });
});
