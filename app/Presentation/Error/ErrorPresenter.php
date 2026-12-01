<?php declare(strict_types=1);

namespace App\Presentation\Error;

use App\Presentation\BasePresenter;
use Nette\Application\BadRequestException;
use Nette\Application\Attributes\Requires;

#[Requires(forward: true)]
final class ErrorPresenter extends BasePresenter
{
    public function renderDefault(\Throwable $exception): void
    {
        $status = $exception instanceof BadRequestException ? $exception->getHttpCode() : 500;
        $this->template->heading = match ($status) {
            400 => 'Akci se nepodařilo dokončit.',
            403 => 'K této stránce nemáte přístup.',
            404 => 'Stránku nebo termín jsme nenašli.',
            default => 'Stránku se nepodařilo načíst.',
        };
    }
}
