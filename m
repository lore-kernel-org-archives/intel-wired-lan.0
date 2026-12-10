Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E2C606A339
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 17:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XczC54Oe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=au+WEUpW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E43BA60B0F;
	Thu, 10 Dec 2026 17:16:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mNI1UbzqxoPb; Thu, 10 Dec 2026 17:16:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8B2260B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796922985;
	b=Ea8sEm4dyV7uGQoEWJj9vdz15U9+W45tqhkVl0A0iiBpadpqafh4KvgdTB694JZ1MSdf
	 0PrStoqrGRkQLPJsS7eNYpaV7Gw+XLDweoJUB/noz5ntK8HkMKDnZz+ZjyFbzjJonhLlG
	 4gA+DKaQkJV71K40A2SVOEN76u/H16P3Naon+8IjJa/OI/dGdbeU5SG7aIdryyWxC90gx
	 JOUxfhGDmf/Orn5SPbrbPlcwPh3aSLtcW4wUCRZczLE6d9T8IXLxytWt1N5tjoXJ6RlRZ
	 wJJztSa0MxhH9Dfc0Num2bUP41TLyN39EEpVUL2s8nhEnmJzXo9e7W35PMUR9IgsoKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=AYAmvQC0tEfuuft8J6v7znT7PvzZZptrc3JZ+RBBOg8=;
	b=Ts29ZqHyshhd4wKwvnEH2jcH2hjk4xsE/oosVU5QjvWY+mVHjdZgA+MewQu4X34mrSjV
	 8jisBbuK1A5XfNhDHq+uBeUNqXILiIHHltR2at8I1kHkFgcBZK4VR3C/rNQLcqnEADjB6
	 HCBvGv6/drspNS3Octe1EqrgAkmzRb5uTLFzFdC1ET4xZDZqk3VzxCUh3m3obSYh8LwFb
	 EhFVnyjolM5DftngQr0TAigfMDn1lblllvqnOASqOS6fx2QF5mXQx0eyaIdlHCbogcJHe
	 fGrAuqaK2/Y8qK5dzl4U2XLD2BnX113x/jihSq8pZ9w2bKiMwwjW1sjeBA6s34T5wxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796922985;
	bh=AYAmvQC0tEfuuft8J6v7znT7PvzZZptrc3JZ+RBBOg8=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XczC54OeFCddJDfKR+/ZSTHXnw3XycqzYYRvqeeAKQ1hRDrGcuYn+ZLFEgVm6N+iK
	 dTsKxWlkbDDvGee17Y6hR1IMyTq6CNfeGMaNNi9G1YgowXruml3MX33U+Jo8zNZH2m
	 SHq08BA/lMVhxbEOwP+HAR1EQ9MvxgHQ/qDKbV1OrYGzEC5kZZ6zYKNcaE8Za8vZkv
	 SOqgeoyL13jW40tKw715bDCnKK1jOW3YkrI4OFPDa1Bb1ZAUFoGTmDol3t5Q2E0Whh
	 R3vXxz4ol5VXiSIxcfjCuPkelNBbfiJEcz00gTCXy1HLmt64LtAVH0+hv+4hfQJF/A
	 OCz5TKN+8JIww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8B2260B13;
	Thu, 10 Dec 2026 17:16:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3936F372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:16:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 14BDD400E3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qOsLBKC9d5YE for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 17:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6775400D8
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=au+WEUpW
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6775400D8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:16:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7A7062FAB;
 Thu, 10 Dec 2026 17:16:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9F31F0092B;
 Thu, 10 Dec 2026 17:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796922980;
 bh=AYAmvQC0tEfuuft8J6v7znT7PvzZZptrc3JZ+RBBOg8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=au+WEUpWiTM+Az7r11PXiKn9X7LuxpuDJ9PRpJUEUPGa6NeLQwav6gFnRXbRoH7eI
 9sMzTCO6tKgFKuF4hPpDOiMx1f6e0x/G/LM6nXLXuoQP8howMoBcXCzxxDiL+GT+mN
 1KKHApiS1BgzV6189WdM3lX8eJeObDHAKB9rPv9TL6UUwdRsU/VQUYlEaIlL+DqQT4
 OcmYXH+hUbXfOr+lm4LPmQJzAVPZxNkAq2aWl2iMMPI5Sc6TyfGKj7Um0zrenWqmjW
 OGEM6FR1Wb9Qj49oB1j9fHK5kxx6uVF48JI8cvboPwOYprsmNLK6ah+PNLL09PtYj2
 ho7PCt4CL/qsQ==
Message-ID: <sashiko-outbox-261724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v17] ice: add support for unmanaged DPLL on
 E830 NIC
To: "Arkadiusz Kubalewski" <arkadiusz.kubalewski@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209170838.657380-1-arkadiusz.kubalewski@intel.com>
References: <20261209170838.657380-1-arkadiusz.kubalewski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:16:19 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ice: unmanaged DPLL seeds lock state before enabling FW
  health events
- [Medium] ice: ICE_FLAG_DPLL set outside pf->dplls.lock in
  ice_dpll_init_unmanaged()
- [Medium] ice: ice_dpll_init_unmanaged() fails to sync prev_dpll_state
  on register
- [Low] ice: data race on pf->dplls.unmanaged between probe and service
  task
--

commit 101ddcc1149dbb5694e13dfddd7c8e3864460092
Author: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>

ice: add support for unmanaged DPLL on E830 NIC

This commit adds read-only DPLL subsystem support for E830 NICs with an
unmanaged ZL80640 CGU, exposing a single PPS DPLL with one input and two
output pins whose lock status is driven by firmware health status events.
It also moves pf->dplls.lock initialization to ice_init_dev() and adds
health_notify_rwsem to synchronize event delivery with teardown.

> diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethe=
rnet/intel/ice/ice_dpll.c
> index 935b3a22b6e12..7298f4101681d 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dpll.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dpll.c

[ ... ]

> @@ -5536,6 +5669,110 @@ static int ice_dpll_init_info_e825c(struct ice_pf=
 *pf)

[ ... ]

> +static int ice_dpll_lock_state_init_unmanaged(struct ice_pf *pf)
> +{
> +	u16 code =3D ICE_AQC_HEALTH_STATUS_INFO_LOSS_OF_LOCK;
> +	struct ice_aqc_health_status_elem buff;
> +	struct ice_dpll *d =3D &pf->dplls.pps;
> +	int ret;
> +
> +	mutex_lock(&pf->dplls.lock);
> +	ret =3D ice_get_last_health_status_code(&pf->hw, &buff, code);
> +	if (!ret) {
> +		d->dpll_state =3D ice_dpll_health_lock_status(&buff);
> +		d->prev_dpll_state =3D d->dpll_state;
> +	}
> +	mutex_unlock(&pf->dplls.lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can unmanaged DPLL lock-status transitions be missed because this takes
its one-time AQ 0xFF22 snapshot before firmware health events are enabled?

In ice_probe(), ice_load() runs ice_dpll_init_unmanaged() before
ice_init_devlink() calls ice_health_init() ->
ice_config_health_events(pf, true).  Any transition during that window is
lost, leaving pf->dplls.pps.dpll_state stale until another hardware
transition occurs.

In addition, neither ice_devlink_reinit_up() nor ice_rebuild() ever
re-calls ice_config_health_events(pf, true), so a reset that clears the
per-PF health event mask (such as ICE_RESET_EMPR) permanently stops
unmanaged DPLL status updates until driver reload.

Also, ice_dpll_is_unmanaged() does not check
ice_is_fw_health_report_supported(&pf->hw), unlike ice_health_init()
which gates ice_config_health_events(pf, true) on it.  Subscribing to
health events before seeding the unmanaged DPLL state on probe/reload and
re-subscribing in ice_rebuild() would close these gaps.

[ ... ]

> @@ -5699,6 +5983,53 @@ void ice_dpll_deinit(struct ice_pf *pf)

[ ... ]

> +static void ice_dpll_init_unmanaged(struct ice_pf *pf)
> +{
> +	struct ice_dpll *d =3D &pf->dplls.pps;
> +	bool notify =3D false;
> +	int err;
> +
> +	if (!ice_pf_src_tmr_owned(pf))
> +		return;
> +	err =3D ice_dpll_init_info_unmanaged(pf);
> +	if (err)
> +		goto err_exit;
> +	err =3D ice_dpll_init_dpll(pf, &pf->dplls.pps, true, DPLL_TYPE_PPS);
> +	if (err)
> +		goto deinit_info;
> +	err =3D ice_dpll_init_pins(pf, true);
> +	if (err)
> +		goto deinit_pps;
> +	set_bit(ICE_FLAG_DPLL, pf->flags);

[Severity: Medium]
Can setting ICE_FLAG_DPLL outside pf->dplls.lock allow a concurrent health
event to pass a NULL d->dpll to dpll_device_change_ntf()?

During ice_probe(), ice_init() clears ICE_SERVICE_DIS and starts
pf->serv_tmr before ice_load() runs ice_dpll_init_unmanaged(), so
ice_service_task() can run ice_dpll_lock_state_set_unmanaged()
concurrently:

CPU0 (ice_probe)                    CPU1 (ice_service_task)
ice_dpll_init_unmanaged()
  ice_dpll_init_dpll()
    d->dpll =3D ...
  set_bit(ICE_FLAG_DPLL, ...)
                                    ice_dpll_lock_state_set_unmanaged()
                                      mutex_lock(&pf->dplls.lock)
                                      test_bit(ICE_FLAG_DPLL, ...) -> true
                                      mutex_unlock(&pf->dplls.lock)
                                      dpll_device_change_ntf(d->dpll)
                                        <-- NULL pointer dereference
  mutex_lock(&pf->dplls.lock)

Because set_bit() and test_bit() are unordered and mutex_unlock() is a
release barrier only, on weakly ordered architectures CPU1 can observe
ICE_FLAG_DPLL set while loading a stale NULL d->dpll.  Moving
set_bit(ICE_FLAG_DPLL, pf->flags) into the pf->dplls.lock critical section
immediately below establishes the release-acquire ordering, matching
ice_dpll_deinit().

> +
> +	mutex_lock(&pf->dplls.lock);
> +	if (d->prev_dpll_state !=3D d->dpll_state) {
> +		d->prev_dpll_state =3D d->dpll_state;
> +		notify =3D true;
> +	}
> +	mutex_unlock(&pf->dplls.lock);
> +	if (notify)
> +		dpll_device_change_ntf(d->dpll);

[Severity: Medium]
Can an ABA lock-status transition straddling dpll_device_register()
suppress dpll_device_change_ntf() and leave userspace with stale state?

dpll_device_register() emits DPLL_CMD_DEVICE_CREATE_NTF by reading the
live d->dpll_state via ice_dpll_lock_status_get() without updating
d->prev_dpll_state:

CPU0 (ice_probe)                      CPU1 (ice_service_task)
ice_dpll_lock_state_init_unmanaged()
  dpll_state =3D prev =3D locked
                                      ice_dpll_lock_state_set_unmanaged()
                                        dpll_state =3D unlocked
ice_dpll_init_dpll()
  dpll_device_register()
    create_ntf -> sends unlocked
                                      ice_dpll_lock_state_set_unmanaged()
                                        dpll_state =3D locked
                                        prev =3D=3D dpll_state -> no notify
ice_dpll_init_unmanaged()
  prev =3D=3D dpll_state -> no notify
    <-- userspace stuck on unlocked

Because unmanaged mode has no periodic polling worker and firmware reports
transitions once, userspace netlink listeners remain stuck on unlocked
until another hardware transition occurs.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index ca97908e43747..84f5fc2472040 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -4761,8 +4758,11 @@ static void ice_init_features(struct ice_pf *pf)
>  	if (ice_is_feature_supported(pf, ICE_F_GNSS))
>  		ice_gnss_init(pf);
> =20
> +	pf->dplls.unmanaged =3D ice_dpll_is_unmanaged(pf);
> +
>  	if (ice_is_feature_supported(pf, ICE_F_CGU) ||
> -	    ice_is_feature_supported(pf, ICE_F_PHY_RCLK))
> +	    ice_is_feature_supported(pf, ICE_F_PHY_RCLK) ||
> +	    pf->dplls.unmanaged)
>  		ice_dpll_init(pf);

[Severity: Low]
Is this plain write to pf->dplls.unmanaged a data race with
ice_process_health_status_event()?

During ice_probe(), ice_init() enables the service task before ice_load()
calls ice_init_features(), so ice_service_task() ->
ice_process_health_status_event() can read pf->dplls.unmanaged
concurrently without a shared lock or READ_ONCE()/WRITE_ONCE().  Using
WRITE_ONCE()/READ_ONCE() or initializing pf->dplls.unmanaged before
ice_init() starts the service task avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209170838.6573=
80-1-arkadiusz.kubalewski@intel.com?part=3D1
