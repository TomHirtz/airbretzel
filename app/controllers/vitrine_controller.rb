class VitrineController < ApplicationController

    allow_unauthenticated_access only: [:index, :reglement, :staffs, :pilotes, :rgpd]

    def index
    end

    def reglement
    end

    def staffs
    end

    def pilotes
    end

    def rgpd
    end

    def login
    end

end