<?php
use TYPO3\CMS\Core\Mail\MailMessage;
use TYPO3\CMS\Core\Utility\GeneralUtility;
use TYPO3\CMS\Fluid\View\StandaloneView;

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);


if (isset($_GET['name']) && isset($_GET['email']) && isset($_GET['dog'])) {
    $recipientName = urldecode($_GET['name']);
    $recipientEmail = urldecode($_GET['email']);
    $dog = urldecode($_GET['dog']);

    // Your existing code goes here
    $standaloneView = GeneralUtility::makeInstance(StandaloneView::class);
    $standaloneView->setTemplatePathAndFilename('fileadmin/template/emailTemplate.html');
    $standaloneView->assign('recipientName', $name);
    $standaloneView->assign('recipientEmail', $email);
    $standaloneView->assign('dog', $dog);

    $emailContent = $standaloneView->render();

    $mail = GeneralUtility::makeInstance(MailMessage::class);
    $mail
        ->setTo([$recipientEmail => $recipientName])
        ->setSubject('Ihre Anfrage auf Wuffifreun.de')
        ->setBody($emailContent, 'text/html')
        ->send();
    echo 'email sent';
    // Add any additional handling or logic as needed
} else {
    echo 'Incomplete information received';
}
}
?>