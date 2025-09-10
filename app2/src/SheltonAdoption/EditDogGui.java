package SheltonAdoption;

import db.DBCon;
import main.Initial;

import javax.swing.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class EditDogGui extends JFrame{
    private JPanel windowPanel;
    private JButton backButton;
    private JButton editButton;
    private JTextField textFieldId;
    private JTextField textFieldName;
    private JTextField textFieldChip;
    private JTextField textFieldWeight;

    Initial in = new Initial();

    public EditDogGui(){
        setDefaultCloseOperation(EXIT_ON_CLOSE);

        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAnimalsGui();
            }
        });
        editButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                DBCon dbCon = new DBCon();
                String values[] = {
                        textFieldId.getText(),
                        textFieldName.getText(),
                        textFieldChip.getText(),
                        textFieldWeight.getText()

                };
                dbCon.editDog(values);
                JOptionPane.showMessageDialog(null, "Dog Edited Successfully!");
                clearInput();
            }

        });
    }
    private void clearInput(){
        textFieldId.setText("");
        textFieldName.setText("");
        textFieldChip.setText("");
        textFieldWeight.setText("");

    }
    public JPanel getWindowPanel(){

        return windowPanel;
    }

}
