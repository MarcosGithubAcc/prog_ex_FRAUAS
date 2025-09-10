package loguigui;

import SheltonAdoption.AdoptionGui;
import db.DBCon;
import main.Initial;

import javax.swing.*;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class login  extends JFrame{

    //Variable

    private JTextField usernameTextfield;
    private JButton closeButton;
    private JButton logInButton;
   // private JTextField passwordTextfield;
    private JPanel windowPanel;
    private JButton button1;
    private JLabel EmailButton;
    private JLabel PasswordButton;
    private JPasswordField passwordField;

    Initial in = new Initial();

    public login(){

        // Close the Pogram with X button
        setDefaultCloseOperation(EXIT_ON_CLOSE);

        // Close Button Login
        closeButton.addActionListener(e -> System.exit(0));

        // Login Button Login
        logInButton.addActionListener(e -> loginAction());
    }

    private void loginAction(){
        try {
            DBCon dbCon = new DBCon();
            int mode = dbCon.getUserMode(usernameTextfield.getText(), passwordField.getText());
            if (mode == 1) {
                setVisible(false);
                dispose();
                in.StarAdoptionGui();
            } else JOptionPane.showMessageDialog(null, "Incorrect Password or Username!");
        } catch (NumberFormatException ex) {
            JOptionPane.showMessageDialog(null, "Username is not exit!");
        }
    }

    public JPanel getLoginWindowPanel(){
        return windowPanel;
    }

    private void createUIComponents() {
        // TODO: place custom component creation code here
    }
}
