# frozen_string_literal: true

class Spree::Api::UsersController < Spree::Api::ResourceController
  def index
    user_scope = model_class.accessible_by(current_ability, :show)
    if params[:ids]
      ids = params[:ids].split(",").flatten
      @users = user_scope.where(id: ids)
    else
      @users = user_scope.ransack(params[:q]).result
    end

    @users = paginate(@users.distinct)
    respond_with(@users)
  end

  private

  attr_reader :user

  def model_class
    Spree.user_class
  end

  def user_params
    permitted_resource_params
  end

  # Password guard backported from solidusio/solidus 3729eb6605 (GHSA-rw5f-4cm4-pc4m).
  def permitted_resource_attributes
    attributes = super

    if action_name == "create" || can?(:update_email, user)
      attributes |= [:email]
    end

    unless action_name == "create" || user == current_api_user || can?(:update_password, user)
      attributes -= [:password, :password_confirmation]
    end

    attributes
  end
end
