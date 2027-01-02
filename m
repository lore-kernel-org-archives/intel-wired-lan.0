Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F5F606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 12:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1p0mtl54;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ds/U6lbs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7211A4031B;
	Sat,  2 Jan 2027 12:05:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c2sKGVkl-YK2; Sat,  2 Jan 2027 12:05:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9802C40513
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798891504;
	b=neyRNbjzxQ4K+XV5AFekd4c/UeZm+N1gH1Rr9iOh2+CiNyMZzEjMHXR3GMDfaC7Q8WY+
	 xCqfARdCO7XtRmpH4p2myca0xziPq2z5FIE1xydl8hivfH+hRB3QzvcSrCkN40yifk743
	 5CSxI72M5OqX/T1k1snRE3Oqu1suEGHy06FirgKGXsp6Fm52L0ETwguJImUgJrvRM3Ctw
	 tN/s/8swwwvXzMqBSaBNmBq+lWGepUw01R7/pQCicqsXqARM4dqO2B8mN4L0XmxpjpqLI
	 h6n/NyTmD4eJcs7MhwRoJbYOiJpsaYMphqTXprtTxB3ZezlcroUcbxoKTBZGI1z8BDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=2QQPXqZksIlD0j6qR/TMv+rlKaS+ufEcrv8RrjwG6ls=;
	b=jxTjEtHD/c7QLRPWRv+1Va/OlL6w9DHXT+rx7X4ZCrdanuc3dW94wNYNp11ofakNOA40
	 C1wWL59hDsFyqXXJtaxpaQbyq1DKZuizaoEvqu4SASqGX2ikTpjKOcfJK+KWitZL3Q2+m
	 oCs8CEic6xxmfgQpm074n8yb90wQEhQptWXqjG0W66ExH2loxRp+TXwre04iFL6leXKxU
	 ePAHUtCWWGtUYsIMQY7Fs5cGIKWWLCGQ4NpGlUCm78sUcTTxFt9lPCjU2a5dyr28kC4c6
	 pE8/l+Lh0am7b9FROnToLwMLisL1plRQOA1V1jPV9A+EdX2xO6L5WAENhUhF15vwHSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ds/U6lbs";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798891504;
	bh=2QQPXqZksIlD0j6qR/TMv+rlKaS+ufEcrv8RrjwG6ls=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=1p0mtl54pfwOcOLl1u9MlmmeDWfJ+YKVlhtm9wkTA76DDdOSUQZBnWe1eR5mvWvtP
	 MABCgjpdFLKo1yGM4ZfPLMpUMMSDT4RP4vuV+0zZQg9xIyOGAVBTqY4hWc/4sfjB5z
	 t51AsOihsq50l0sobJcTi8d3vJoEvRlFpL5m55W3wnZCmNKBLXoKtrXxd4WeXs95x0
	 M+mFy45fLV2h8MpAVydQxfzLXuIBt5A8Wf5Czi+DQX6oiPCLh1FuIRfHlLhNkhs+nr
	 KTFHpIBZNmB8zd/mI1gU6IUmEaVqoj7JRm5BcBbFxe0G4XjsQ/8dPWckEYaRF4wfdh
	 uB+XrPHwCyijA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9802C40513;
	Sat,  2 Jan 2027 12:05:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A7FB63D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:05:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99D024031B
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BtDAo6l85MaQ for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 12:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 90AF840513
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ds/U6lbs
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90AF840513
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:04:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 736326017D;
 Sat,  2 Jan 2027 12:04:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172401F000C4;
 Sat,  2 Jan 2027 12:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798891498;
 bh=2QQPXqZksIlD0j6qR/TMv+rlKaS+ufEcrv8RrjwG6ls=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ds/U6lbs479Wbn2gAwnWA9+mnIMvV7mr9QRSQgk2E1ktD4/RgLgyAcKYBgoIcCm9j
 druT6bmfbexpyrVmJHJF0xWqt5jdP0hquIYhqSdrHbXZh8IH6h/+C8NeuLtQuiIbNb
 eE9TThKc1i4r0wlBnVRz7xmSCP8ViOlSuOgymL3qADNU6PglExw35DGU917nOIIekq
 V2GuIisDo2s60O1sau6ROJGvzt4Gg/lgm8gRNo7BjHmwblxJG1S5i3K4SZb0oonv0K
 b7+LmT6QjkaGf0QAkVzU79QrC0iraLP/U5nAm1JCzWa3kcfAiIBOMG65cCBrQ40u50
 CwSdaDRjtmkMw==
Message-ID: <sashiko-outbox-295391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/2] igb: keep the time of the i210 clock over a
 reset
To: "Nick Hainke" <nick.hainke@posteo.de>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20270101120406.77840-2-nick.hainke@posteo.de>
References: <20270101120406.77840-1-nick.hainke@posteo.de>
 <20270101120406.77840-2-nick.hainke@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:04:57 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: data race on ptp_time_lost and ptp_time_saved across
  igb_reset()
--

commit fb3ee03c102ff0b93032e1fae7473849aef161c2
Author: Nick Hainke <nick.hainke@posteo.de>

igb: keep the time of the i210 clock over a reset

This commit saves the i210/i211 PTP clock time before a hardware reset in
igb_reset() and restores it plus the elapsed reset duration in
igb_ptp_reset(), while falling back to system time after resume or a PCI
slot reset.

> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ether=
net/intel/igb/igb_ptp.c
> index b5adc1d1fe066..5d30267ff33e2 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -1484,6 +1484,34 @@ void igb_ptp_stop(struct igb_adapter *adapter)
>  	}
>  }
> =20
> +/**
> + * igb_ptp_time_save - Read the clock that a reset is about to clear.
> + * @adapter: Board private structure.
> + **/
> +void igb_ptp_time_save(struct igb_adapter *adapter)
> +{
> +	struct e1000_hw *hw =3D &adapter->hw;
> +	unsigned long flags;
> +
> +	/* After a suspend or a PCI slot reset the clock counts as lost. */
> +	if (adapter->ptp_time_lost) {
> +		adapter->ptp_time_lost =3D false;
> +		return;
> +	}
> +
> +	if (!(adapter->ptp_flags & IGB_PTP_ENABLED))
> +		return;
> +
> +	if (hw->mac.type !=3D e1000_i210 && hw->mac.type !=3D e1000_i211)
> +		return;
> +
> +	spin_lock_irqsave(&adapter->tmreg_lock, flags);
> +	adapter->ptp_reset_start =3D ktime_get();
> +	igb_ptp_read_i210(adapter, &adapter->prev_ptp_time);
> +	adapter->ptp_time_saved =3D true;
> +	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
> +}
> +

[Severity: Medium]
Can concurrent igb_reset() callers race on adapter->ptp_time_lost and leave
adapter->ptp_time_saved stale?

__igb_resume() and igb_io_slot_reset() set ptp_time_lost =3D true and call
igb_reset() without rtnl_lock(), __IGB_RESETTING, or tmreg_lock.
igb_watchdog_task() also calls igb_reset() unlocked on media-swap PHYs
(including i210 SGMII), and igb_down() does not cancel watchdog_task:

CPU0                              CPU1
__igb_resume()                    igb_watchdog_task()
  adapter->ptp_time_lost =3D true;
  igb_reset()                       igb_reset()
                                      igb_ptp_time_save()
                                        if (adapter->ptp_time_lost)
                                          ptp_time_lost =3D false;  <-- race
    igb_ptp_time_save()
      igb_ptp_read_i210(...)  <-- reads uninitialized SYSTIM
      ptp_time_saved =3D true;

Here igb_watchdog_task() consumes ptp_time_lost, so __igb_resume() saves
uninitialized SYSTIM registers and restores a bogus PHC timestamp.  If
igb_watchdog_task() sets ptp_time_saved first, the early return leaves it
set so igb_ptp_reset() restores stale time instead of ktime_get_real_ts64().

Passing a boolean clock-lost parameter to igb_reset() instead of mutating
adapter->ptp_time_lost, and clearing adapter->ptp_time_saved under
adapter->tmreg_lock when the clock is lost, would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101120406.7784=
0-1-nick.hainke@posteo.de?part=3D1
