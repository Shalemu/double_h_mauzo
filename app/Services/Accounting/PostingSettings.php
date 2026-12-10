<?php

namespace App\Services\Accounting;

use App\Models\Setting;

/**
 * Accounting › Posting Settings: whether automatic posting is on, the
 * go-live date (records dated before it are never posted), and which kinds
 * of record are posted.
 */
class PostingSettings
{
    public const ENABLED = 'posting_enabled';
    public const GO_LIVE = 'posting_go_live';

    public static function enabled(): bool
    {
        return Setting::get(self::ENABLED, '0') === '1';
    }

    public static function goLive(): ?string
    {
        return Setting::get(self::GO_LIVE);
    }

    public static function sourceEnabled(string $source): bool
    {
        return Setting::get('posting_source_' . $source, '1') === '1';
    }

    /** Whether new and changed records of $source post themselves. */
    public static function active(string $source): bool
    {
        return self::enabled() && self::goLive() && self::sourceEnabled($source);
    }

    /** Whether a record dated $date falls in the posting period. */
    public static function covers(?string $date): bool
    {
        $goLive = self::goLive();

        return $goLive !== null && $date !== null && substr($date, 0, 10) >= $goLive;
    }

    public static function save(bool $enabled, string $goLive, array $sources): void
    {
        $values = [self::ENABLED => $enabled ? '1' : '0', self::GO_LIVE => $goLive];
        foreach (array_keys(AutoPosting::SOURCES) as $source) {
            $values['posting_source_' . $source] = in_array($source, $sources, true) ? '1' : '0';
        }
        Setting::put($values);
    }
}
