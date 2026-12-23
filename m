Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B7D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 22:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=H9qFGGiK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXbiW+43
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C5C840BCB;
	Wed, 23 Dec 2026 22:08:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mLkKYw6rk5wP; Wed, 23 Dec 2026 22:08:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 684AA40B87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063722;
	b=MnROvrsbnU7aZ2yg3Q+0EYYYXJhpUJ9/b6MsJvTkTCKe7bNL7kD0Uia1P+tNdMxSskR+
	 GTPYtejachfDOkx5O9Bi4ALamzkFyo+lkkhqForkS6FCVZgWlD3HoZrciNXauRz3In5cu
	 tnewd4JWMN/RUnG4Biz6xx2S3LZzrC4dtBBCIv+FX2nW0fEGvH4DK2vr0nM2g5xJKT54m
	 cZ8Zry+q2uatcyn+jIcTibpwtdoq4aZZTh7ro2++W1t53Ceg/VS0SklraOZ1nTCW7oMGq
	 3wOXrCtnjaVtE6Aaf/3/IkDLlaarVoM8xlhpzq1uRWY14fic9IqIvg7F1Y6Nx0wF2ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=62p18vzfFt+VqBlml+m+TlWOKaxxg6eQM8fkC7HOQTk=;
	b=XTPsi+IBc7q15X7jLHAfr6+SqwnTOkVgb+9L02xLszhokNmxU2ZYMjsdmORJjOS3Lige
	 sLbuHWRucij1h6ZFN9kLaJ7KH3Vo327o6qvyelu9MO1jNYoArEdjizE5CiBZDqtzHY2ff
	 0yO3+OtQNP0+MdoHl/tsbONQ76p1Z5ESKXgsAXR7Acn1p1KY5HkhLUn4HNsDbfwwlhFm4
	 B2zpfR3A/qM/TN63fQj5dP4jt6ictoVwoo8wq8YflFswSGWbD+VEG6EVHZ1FO1o+hsRCH
	 2mhg0n3pTm2ejSOvCSB0zZxypPl9MHadfBlNTMSdlEFNe2nu2jvuDPPuZCzuUZ8aBBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798063722;
	bh=62p18vzfFt+VqBlml+m+TlWOKaxxg6eQM8fkC7HOQTk=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=H9qFGGiKeXf+pa9K4SZnyLQlO2j6xcRwjI18U3Z3ntqApWhfkWkO0Hhh8jxgXvs0B
	 mdEbb5s1HjJq5TDK6NM2kl5FKtkbu/8PzoWipW8dP7yQ263okXV1+8JMVin7VG6z1o
	 h+0F0h1NDho8SOEwOnNMhjS6PMWgcqWnIWp5/zD8lBfktmqMsC4bgJGbuzHj0mmJ7v
	 DysNpI3/IA4LzYMz1uOJgkEOmHA0OlAlQ+THSZd73n/nxkzoLrRV26igVZm5KhIWhr
	 QV+4sgx75opv8itGaCP9T8bvuJDpajFh/1HbIbzQTJGPKKKK1LBsDR2nboW1G7Uvaj
	 ynl/IWekyxL2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 684AA40B87;
	Wed, 23 Dec 2026 22:08:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 877E32F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 22:08:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6DDE8608E0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 22:08:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOt12ylzSpq3 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 22:08:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 42EC460708
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OXbiW+43
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42EC460708
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 22:08:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 397966132E;
 Wed, 23 Dec 2026 22:08:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E2E1F000D9;
 Wed, 23 Dec 2026 22:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798063716;
 bh=62p18vzfFt+VqBlml+m+TlWOKaxxg6eQM8fkC7HOQTk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OXbiW+43zVM4ItijTM9VAwF7nVHexipeVI7nDHGIjsnsati/RHZIXJrIp86IieSU5
 NYw3X5wHqEol2Qb3Ghk5hyYtoWYhCVnn6UNPgJhylgL3saeMvd8BeWTS4r6T5ARvhD
 PqwNxz12QqcI9uT9SMtTb1EZInKw/8eCEYhcMVABW9uJt+pIJdag1Obs0Ue6ZV1he6
 U9ha7BBr6rQCJsuCG8b+VlbadNTlGT+NcVH38LqYIXc9mC5Ooty4r8YnZWXfM0Z1NL
 gVJWdLO4Xz0roLa0/bbzHcrSReYEw0pH/p0XRs1jVQfUtW3WT7D4k22ze4fLuXNBX1
 XZeyPd5QxCfSw==
Message-ID: <sashiko-outbox-286606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3 2/2] i40e: return the error when a DCB change
 fails after port Tx suspend
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261222220820.1792330-3-jameswidner2@gmail.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
 <20261222220820.1792330-3-jameswidner2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 22:08:36 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] i40e: PF reset on DCB Updated failure leaves CORER/GLOBR DCB
  registers dirty
- [Low] i40e: duplicate PF reset scheduled in i40e_hw_dcb_config() on
  resume failure
--

commit ec400bd8275cefcad5df18d38e0f39177a4de8ff
Author: James Widner <jameswidner2@gmail.com>

i40e: return the error when a DCB change fails after port Tx suspend

This commit preserves the configuration error in i40e_hw_dcb_config()
when port Tx resume succeeds, updates I40E_FLAG_DCB_ENA only together
with hw->local_dcbx_config, skips Set LLDP MIB on error, and requests a
PF reset if the DCB Updated command fails.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/et=
hernet/intel/i40e/i40e_main.c
> index 937d9536095d3..999700dfb794e 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c

[ ... ]

> @@ -7079,17 +7074,28 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct=
 i40e_dcbx_config *new_cfg)
>  		dev_info(&pf->pdev->dev,
>  			 "DCB Updated failed, err %pe aq_err %s\n",
>  			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
> +		reset =3D true;
>  		goto out;
>  	}

[ ... ]

>  out:
>  	/* Re-start the VSIs if disabled */
>  	if (need_reconfig) {
> +		int cfg_ret =3D ret;
> +
>  		ret =3D i40e_resume_port_tx(pf);
> =20
>  		clear_bit(__I40E_PORT_SUSPENDED, pf->state);
> @@ -7097,6 +7103,12 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct =
i40e_dcbx_config *new_cfg)
>  		if (ret)
>  			goto err;

[Severity: Low]
Can this schedule a duplicate PF reset when both i40e_aq_dcb_updated()
and i40e_resume_port_tx() fail?

On failure, i40e_resume_port_tx() already sets __I40E_PF_RESET_REQUESTED
and calls i40e_service_event_schedule().  Jumping to err: with reset
still true runs both a second time.

Because i40e_reset_subtask() clears __I40E_PF_RESET_REQUESTED without
holding rtnl_lock(), the worker can consume the first request before
err: executes, leaving the bit set after rebuild for a redundant second
PF reset:

CPU0                              CPU1
i40e_resume_port_tx()
  set_bit(__I40E_PF_RESET_REQUESTED)
  i40e_service_event_schedule()
                                  i40e_reset_subtask()
                                    clear_bit(__I40E_PF_RESET_REQUESTED)
                                    ...starts first PF reset...
err:
  set_bit(__I40E_PF_RESET_REQUESTED)  <-- triggers second PF reset

Clearing reset =3D false before goto err on i40e_resume_port_tx() failure
avoids the duplicate scheduling.

[ ... ]

>  err:
> +	/* Part of the new configuration is in use: go back to the default */
> +	if (reset) {
> +		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
> +		i40e_service_event_schedule(pf);
> +	}
>  	return ret;
>  }

[Severity: Medium]
Does a PF reset leave the port DCB and Rx packet buffer registers dirty
on devices without I40E_HW_CAP_USE_SET_LLDP_MIB?

Before i40e_aq_dcb_updated(), i40e_hw_dcb_config() programs
I40E_PRTDCB_*, I40E_PRTRPB_*, I40E_PRT_SWR_PM_THR, and
I40E_PRTMAC_HSEC_CTL_* registers and updates pf->pb_cfg.  Those
registers belong to the CORER/GLOBR reset domain rather than the PF
reset domain.

On X710/XL710 firmware earlier than 4.40 (without
I40E_HW_CAP_USE_SET_LLDP_MIB), i40e_rebuild() -> i40e_init_pf_dcb() ->
i40e_dcb_sw_default_config() never reprograms those registers or resets
pf->pb_cfg back to 1-TC defaults.  Hardware stays configured with the
rejected multi-TC Rx ETS, PFC, UP2TC, and Rx packet buffer settings
while the driver clears I40E_FLAG_DCB_ENA and rebuilds VSIs for one TC,
and enable_switching_comp_ets can fail and clear I40E_FLAG_DCB_CAPABLE.

This also contradicts the commit message statement that the rebuild
sets the driver's default configuration with one traffic class.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222220820.1792=
330-1-jameswidner2@gmail.com?part=3D2
