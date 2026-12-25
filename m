Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67522606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 06:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0iZEdIr8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5OF9Cny
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3139A605EE;
	Fri, 25 Dec 2026 06:32:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z2t4qkX7_OrK; Fri, 25 Dec 2026 06:32:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3A9AD60652
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798180321;
	b=X0ap+PeAoR4LLZh6jfF/y009GLrCds8gpUTH0RMHFDUjHY/DhBsBfoxfTnTt5kvNazcJ
	 hkLeLQjSSqJ4sAZa3HLTFNt/rFYeOK7mgwhnEkZrRImWAksV+jyM2maEG9NP44Q9tB0/K
	 L+gVV0IuWxRaINAsKdDr/wvZbmmbX6cJZATjfHcjlzmnxASo5+BujZdC0zpvE7VSbjXuu
	 tDeelDxUKHg1HEQRuAcp35pdiVKrZJ2O+wtzvD8agG8gDdmqiO9VBsA1SS7x/2rEQ5WOy
	 O2pzL9YE4DBGFdsCQ7QBeKluI4GeV4Q3uhO3cmdquZ/eAgiO3S0SiRfBDid4qwN9J9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798180321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MKS73PG85Kw6yr4YJ91izGsEzVWp7g8AMx1xbAU0NJI=;
	b=HTogCnBwOtIUOXaO5RQbjuORx565jLAkat5AVZYIl1XBSb2CB+pbtDllUXobp7Gq3Qgo
	 9HQTaY9MpWaNFiATw/dEE/bvHPzpLd8+6Emlp8rUnOHmY2NnkiEZN2QfwW9o48vzonJPu
	 ZrAXKWiBKUE4ulMRM6uij3qJod5kgSg4u4+0RnPq8Yrr5f/oMb+uFTwLXtdxqnO8Zoukv
	 CTREAAflzSGYgwpwaFx8tWAtZeE9PiaOoZRwyYF20vph0AKEQFQWrAQRy1Jog1cqzxXP1
	 srg94afU7G1Ua9hsXclyT8GN6Q7YVoPwvTb63rpDvGihatmsl8anbz/Jpsbcw5cvqLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798180321;
	bh=MKS73PG85Kw6yr4YJ91izGsEzVWp7g8AMx1xbAU0NJI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0iZEdIr8po9+OinGCBfQZs2/ysAeiVYQnid7dJ+OzbX2ZcvIGEDTW8YrbgAewpYKa
	 tqpDiC6T6jvUtz+DHgJNcSPkuXJU26N4AVnssLpnx+17OWoRmdh+m5aFhNEvn9o7H+
	 63CsJTHwdAg4fFdHqOb9GG/3KSxSMhdebY4BegR9YfblBpF3a1MV4aaTjMKxCylb1Y
	 KWQlKuqneppwbDn2Q80E8gqNr4uPHm8fwSK9tCCzNYyGpLb9lU0HzUCdHqdNhYB4Ok
	 I+D2RFoI1HdjfCtksDW/HDd9KXSe0VYoKLttjykqz+xrt5SVxixxnqo3d6cwYYF/Fr
	 34sYE2a4mvzGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A9AD60652;
	Fri, 25 Dec 2026 06:32:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D66CD2F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:31:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C83C840AAD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:31:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YcMy0ZOMnTln for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 06:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BA4EF40AAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=b5OF9Cny
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA4EF40AAB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 06:31:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B5CC36010D;
 Fri, 25 Dec 2026 06:31:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE7F1F000D9;
 Fri, 25 Dec 2026 06:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798180317;
 bh=MKS73PG85Kw6yr4YJ91izGsEzVWp7g8AMx1xbAU0NJI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=b5OF9CnyaXG++jgCheFU4o1ggPdHCOOpdKH6X+cV/Lvqq4ugp2tpvQWeauwLioQuC
 F5F4YZbet1IINl5/uY59e1Uc5JXvQiNUP0tcx7ikH4G6cKCQdAmNJ4dS1Tq4PG0HCp
 fRv3aljHSQ4JOsrRU0+qaFezHJrWe12pFZ8XSIhyWRpg5wLQtS4nYKKC+bQC9cl+RM
 9JlJrRxrVTRhaIa5iGBqK7AFJi2S8YCHGJuFb2rQcQ4ZHHsN/eapch1u5NG0VJwles
 hqbIPpJ7ans/a+28iye5nYQ0G19QGNNv+rkxMSudUPuW8p7BRfDeWozIgBOE+jee/v
 rp9/qIWRNNMEw==
Message-ID: <sashiko-outbox-287950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 3/3] igc: block PHC access while the clock is
 unusable
To: "Chwee-Lin Choong" <chwee.lin.choong@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261224131856.2169324-4-chwee.lin.choong@intel.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
 <20261224131856.2169324-4-chwee.lin.choong@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 06:31:57 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] igc: igc_ptp_feature_enable_i225() -EBUSY breaks teardown
  causing UAF
- [Medium] igc: redundant nested lock and tmreg_lock contention in
  igc_ptp_getcyclesx64()
--

commit 42f8c65954a3f6f93667d6ca5fbaa23ccf793c8a
Author: Chwee-Lin Choong <chwee.lin.choong@intel.com>

igc: block PHC access while the clock is unusable

This commit checks ptp_blocked in the remaining PHC callbacks so they
return -EBUSY (or defer the TIMINCA write in adjfine()) when the device
is resetting or runtime suspended.

> diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ether=
net/intel/igc/igc_ptp.c
> index 35eb30f2b4c81..a5d037b9d1170 100644
> --- a/drivers/net/ethernet/intel/igc/igc_ptp.c
> +++ b/drivers/net/ethernet/intel/igc/igc_ptp.c

[ ... ]

> @@ -281,6 +298,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_cl=
ock_info *ptp,
>  			tsim_mask =3D IGC_TSICR_AUTT0;
>  		}
>  		spin_lock_irqsave(&igc->tmreg_lock, flags);
> +		if (igc->ptp_blocked) {
> +			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
> +			return -EBUSY;
> +		}
>  		tsauxc =3D rd32(IGC_TSAUXC);
>  		tsim =3D rd32(IGC_TSIM);
>  		if (on) {

[ ... ]

> @@ -391,6 +416,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_cl=
ock_info *ptp,
> =20
>  	case PTP_CLK_REQ_PPS:
>  		spin_lock_irqsave(&igc->tmreg_lock, flags);
> +		if (igc->ptp_blocked) {
> +			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
> +			return -EBUSY;
> +		}
>  		tsim =3D rd32(IGC_TSIM);
>  		if (on)
>  			tsim |=3D IGC_TSICR_SYS_WRAP;

[Severity: High]
Can returning -EBUSY here when on =3D=3D 0 cause a use-after-free of
adapter->ptp_clock during device removal?

In igc_remove(), igc_ptp_stop() runs before pci_clear_master() and
unregister_netdev(), while device interrupts are still enabled.
igc_ptp_stop() calls igc_ptp_suspend() -> igc_ptm_stop(), which sets
ptp_blocked without clearing IGC_TSIM or IGC_TSAUXC, and then calls
ptp_clock_unregister().

CPU0                                 <hardirq>
igc_remove()
  igc_ptp_stop()
    igc_ptp_suspend()
      igc_ptm_stop()
        ptp_blocked =3D true
    ptp_clock_unregister()
      ptp_disable_all_events()
        enable(..., 0) -> -EBUSY
      pps_unregister_source()
      put_device(&ptp->dev)
                                     igc_tsync_interrupt()
                                       ptp_clock_event(ptp_clock, ...)
                                         <-- use-after-free
  pci_clear_master()
  unregister_netdev()

ptp_disable_all_events() ignores the -EBUSY return, leaving EXTTS and
PPS interrupts armed while ptp_clock is freed.  Any SYSTIM wrap or
EXTTS edge interrupt firing in this window dereferences the freed
adapter->ptp_clock in igc_tsync_interrupt().

[ ... ]

> @@ -1131,14 +1160,22 @@ static int igc_ptp_getcyclesx64(struct ptp_clock_=
info *ptp,
>  	struct igc_hw *hw =3D &igc->hw;
>  	unsigned long flags;
> =20
> -	spin_lock_irqsave(&igc->free_timer_lock, flags);
> +	spin_lock_irqsave(&igc->tmreg_lock, flags);
> +
> +	if (igc->ptp_blocked) {
> +		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
> +		return -EBUSY;
> +	}
> +
> +	spin_lock(&igc->free_timer_lock);
> =20
>  	ptp_read_system_prets(sts);
>  	ts->tv_nsec =3D rd32(IGC_SYSTIML_1);
>  	ts->tv_sec =3D rd32(IGC_SYSTIMH_1);
>  	ptp_read_system_postts(sts);
> =20
> -	spin_unlock_irqrestore(&igc->free_timer_lock, flags);
> +	spin_unlock(&igc->free_timer_lock);
> +	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
> =20
>  	return 0;
>  }

[Severity: Medium]
Does igc_ptp_getcyclesx64() need to acquire tmreg_lock and still nest
free_timer_lock inside it?

free_timer_lock has no other acquisition sites in the driver, so
nesting it inside tmreg_lock adds a redundant lock/unlock pair on every
call without adding synchronization.

Taking tmreg_lock also couples Timer 1 vclock reads (called up to 25
times per ioctl in ptp_sys_offset_extended()) to Timer 0 PHC
operations, PEROUT hardirqs in igc_tsync_interrupt(), and
igc_ptp_reset() (which polls under tmreg_lock for up to 100 us).

Synchronizing ptp_blocked transitions with free_timer_lock instead
would keep Timer 1 reads decoupled from tmreg_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224131856.2169=
324-1-chwee.lin.choong@intel.com?part=3D3
