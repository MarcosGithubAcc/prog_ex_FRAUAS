package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class DeleteDoggui extends JFrame{
    private JPanel windowpanel;
    private JButton backButton;
    private JButton deleteButton;
    private JTextField textFieldId;

    Initial in = new Initial();

    public DeleteDoggui(){

        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAnimalsGui();
            }
        });
        deleteButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                DBCon dbCon = new DBCon();
                String values[] = {
                        textFieldId.getText()
                };
                dbCon.deleteDog(values);
                JOptionPane.showMessageDialog(null, "Dog Deleted Successfully!");
                clearInput();
            }
        });
    }
    private void clearInput() {
        textFieldId.setText("");
    }

    public JPanel getWindowPanel(){

        return windowpanel;
    }
}
