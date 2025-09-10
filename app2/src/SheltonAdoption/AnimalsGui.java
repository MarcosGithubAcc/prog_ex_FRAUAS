package SheltonAdoption;

import javax.swing.*;

import main.Initial;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class AnimalsGui extends JFrame{
    private JPanel windowPanel;
    private JButton backButton;
    private JButton updateButton;
    private JButton editButton;
    private JButton DeleteButton;
    private JButton archiveButton;
    private JButton addButton;
    private JButton showButton;
    private JButton button2;
    Initial in = new Initial();

    public AnimalsGui(){
        setDefaultCloseOperation(EXIT_ON_CLOSE);

        backButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {

                setVisible(true);
                dispose();
                in.StarAdoptionGui();
            }
        });

        addButton.addActionListener(e -> {
            setVisible(true);
            dispose();
            in.StarAddHundGui();
        });

        showButton.addActionListener(e -> {
            setVisible(false);
            dispose();
        });

        editButton.addActionListener(e -> {
            setVisible(false);
            dispose();
        });

        updateButton.addActionListener(e -> {
            setVisible(false);
            dispose();
        });

        archiveButton.addActionListener(e -> {
            setVisible(false);
            dispose();
        });

        DeleteButton.addActionListener(e -> {
            setVisible(false);
            dispose();
        });

        addButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarAddHundGui();
            }
        });
        showButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarShowDogGui();
            }
        });
        editButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarEditDogGui();
            }
        });
        updateButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarUpdateDogGui();
            }
        });
        archiveButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarArchivDogGui();
            }
        });
        DeleteButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StarSuprimerDogGui();
            }
        });
    }

    public JPanel getWindowPanel(){
        return windowPanel;
    }
}
