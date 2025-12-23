package org.demo.actions;

import com.opensymphony.xwork2.ActionContext;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.struts2.interceptor.SessionAware;
import org.demo.actions.beans.AlumnoBean;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * <code>Set welcome message.</code>
 */
public class AlumnosAction extends ActionSupport implements SessionAware {

    private Map<String, Object> session;
    private AlumnoBean alumnoBean = new AlumnoBean();
    private List<AlumnoBean> alumnos;

    public static final String MESSAGE = "hello.message";
    public static final String TITTLE_FORM_MESSAGE = "form.tittle.message";
    private String message;
    private String formTittleMessage;

    @Override
    public String execute() throws Exception {
        setMessage(getText(MESSAGE));
        setFormTittleMessage(getText(TITTLE_FORM_MESSAGE));
        return SUCCESS;
    }

    @SuppressWarnings("unchecked")
    private List<AlumnoBean> getListaAlumnos() {
        List<AlumnoBean> lista = (List<AlumnoBean>) session.get("alumnos");

        if (lista == null) {
            lista = new ArrayList<>();
            session.put("alumnos", lista);
        }
        return lista;
    }

    public String altaAlumno() {
        getListaAlumnos().add(alumnoBean);
        return SUCCESS;
    }

    public String findAlumno() {
        List<AlumnoBean> alumnos = getListaAlumnos();

        if (alumnoBean == null || alumnoBean.getDNI() == null) {
            return INPUT;
        }

        for (AlumnoBean a : alumnos) {
            if (a.getDNI().equals(alumnoBean.getDNI())) {
                alumnoBean = a;
                return SUCCESS;
            }
        }

        // No encontrado
        addActionError("Alumno no encontrado");
        return INPUT;
    }

    @Override
    public void validate() {

        // Validar solo cuando se está dando de alta
        if ("altaAlumno".equals( ActionContext.getContext().getName()) || "findAlumno".equals( ActionContext.getContext().getName())) {
            if (alumnoBean == null || alumnoBean.getDNI() == null
                    || alumnoBean.getDNI().trim().isEmpty()) {
                addFieldError("dni", "El DNI es obligatorio");
                return;
            }

            List<AlumnoBean> alumnos = getListaAlumnos();

            if ("altaAlumno".equals( ActionContext.getContext().getName())) {
                for (AlumnoBean a : alumnos) {
                    if (a.getDNI().equals(alumnoBean.getDNI())) {
                        addFieldError(
                                "dni",
                                "Ya existe un alumno con ese DNI"
                        );
                        break;
                    }
                }
            }

            if("findAlumno".equals( ActionContext.getContext().getName())){
                if(alumnos.isEmpty()){
                    addFieldError(
                            "dni",
                            "La lista de alumnos esta vacía"
                    );
                }else {
                    boolean alumnoEncontrado = false;
                    for(AlumnoBean a : alumnos){
                        if(a.getDNI().equals(alumnoBean.getDNI())){
                            alumnoEncontrado = true;
                            break;
                        }
                    }
                    if(!alumnoEncontrado){
                        addFieldError(
                                "dni",
                                "No existe ningún alumno con ese DNI"
                        );
                    }
                }
            }

        }
        return;
    }

    @Override
    public void setSession(Map<String, Object> session) {
        this.session = session;
    }

    public String getFormTittleMessage() {
        return formTittleMessage;
    }

    public void setFormTittleMessage(String formTittleMessage) {
        this.formTittleMessage = formTittleMessage;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public AlumnoBean getAlumnoBean() {
        return alumnoBean;
    }

    public void setAlumnoBean(AlumnoBean alumnoBean) {
        this.alumnoBean = alumnoBean;
    }

    public List<AlumnoBean> getAlumnos() {
        return alumnos;
    }

    public void setAlumnos(List<AlumnoBean> alumnos) {
        this.alumnos = alumnos;
    }
}
