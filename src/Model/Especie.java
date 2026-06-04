package Model;

public class Especie {
	private int id;
	private String nombreCientifico;
	private String familia;
	private String dieta;
	private double ph;
	private String temperatura;
	private String temperamento;

	public Especie() {
		super();
	}

	public Especie(int id, String nombreCientifico, String familia, String dieta, double ph, String temperatura) {
		super();
		this.id = id;
		this.nombreCientifico = nombreCientifico;
		this.familia = familia;
		this.dieta = dieta;
		this.ph = ph;
		this.temperatura = temperatura;
	}

	public Especie(String nombreCientifico, String familia, String dieta, String temperamento) {
		super();
		this.nombreCientifico = nombreCientifico;
		this.familia = familia;
		this.dieta = dieta;
		this.temperamento = temperamento;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getNombreCientifico() {
		return nombreCientifico;
	}

	public void setNombreCientifico(String nombreCientifico) {
		this.nombreCientifico = nombreCientifico;
	}

	public String getFamilia() {
		return familia;
	}

	public void setFamilia(String familia) {
		this.familia = familia;
	}

	public String getDieta() {
		return dieta;
	}

	public void setDieta(String dieta) {
		this.dieta = dieta;
	}

	public double getPh() {
		return ph;
	}

	public void setPh(double ph) {
		this.ph = ph;
	}

	public String getTemperatura() {
		return temperatura;
	}

	public void setTemperatura(String temperatura) {
		this.temperatura = temperatura;
	}

	public String getTemperamento() {
		return temperamento;
	}

	public void setTemperamento(String temperamento) {
		this.temperamento = temperamento;
	}

	
}
