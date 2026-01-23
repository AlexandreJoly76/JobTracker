class JobsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_job, only: %i[ show edit update destroy ]

  def index
    @jobs = current_user.jobs.order(created_at: :desc)
    @job = Job.new
  end

  def show; end

  def edit; end

  def create
    @job = current_user.jobs.build(job_params)

    respond_to do |format|
      if @job.save
        # 👇 LA LIGNE MAGIQUE : Active le mode sans rechargement
        format.turbo_stream
        format.html { redirect_to jobs_url, notice: "Job créé !" }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @job.destroy!

    respond_to do |format|
      format.html { redirect_to jobs_url, notice: "Candidature supprimée." }

      format.turbo_stream do
        # Astuce : On regarde d'où vient le clic (Referer)
        # Si on est sur la liste (/jobs), on fait l'animation de suppression
        if request.referer == jobs_url
          render :destroy
        else
          # Si on est sur la page Edit, on force la redirection vers l'accueil
          redirect_to jobs_url, notice: "Candidature supprimée."
        end
      end
    end
  end
  def update
    respond_to do |format|
      if @job.update(job_params)
        format.html { redirect_to jobs_url, notice: "Job mis à jour." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  private
    def set_job
      @job = current_user.jobs.find(params[:id])
    end

    def job_params
      params.require(:job).permit(:company, :position, :status)
    end
end
