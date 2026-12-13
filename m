Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6152606A6A1
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pkNzc8Lr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPJAQ5D4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5BCD605DA;
	Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IChnpV4u06SE; Sun, 13 Dec 2026 15:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFDCC60616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175084;
	b=fWMuCqt0aVHw3WZ7hKPb5PpCAUO6WQ1PsNe5fmurOL5etKPq5L62B7FMKHMKOteJL7RN
	 7bUWHg94yKlx8WEajb685DxSnF+e9eFkrlnZxdxCxhxNPR+z2Q+uIKlqVemee3AeZH1l1
	 Ag6LGU82PqgEp0CtGY/Y9ieksHBn2xAsdHcKY1JPrrTI9AT/gLDid239GC04pNuXXwPlF
	 KWs21EVJy26B2hU++vyv/HQfSAhJA15u/Gp+gUiXWnnGgmnUQuhsaL4wyp1HvFYI3cGWg
	 bKV43hul9ZtQ6vr8AKg205nUsjiIDozCTn4OmZv7uOnAbuBrAvPyZF19bGZEko1Lw7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dkQ23XxkPvgFau+DZCX4Nh7bcJvi7A+eLl8Yn208F1c=;
	b=rytu2frtvWwN/IJIp/djeloGTcxjmeJ/HfK1fi9wqI++d1wr/gbrHPOxeyzEj43xH8gj
	 nRI2903rrqxKI1uGonHa9Mjw2KifhrLuFUUdciV/WgPeR+gI+smcjOXHzqaZHtgPBwwtB
	 +zI6nyQDazfYEjArndg6Yu1MCDqY5vCYEuU0R9Rr2tC6Ho0Fr0JiusR2Ftw3Kp1mjUXgf
	 Pf1eTqyvEAaQwSCujdcb8E6T68nhRiLxLgfP5Qi0bnnEYXVEA0GdQ+Zy6M52BZUqiwJ39
	 5Hn4SKm3S/gMRubytG9423ts7PWuZ7ks8HWqeDR6O2j2PFjYpLOrdEOJ+XJ0MwaFpGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPJAQ5D4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797175084;
	bh=dkQ23XxkPvgFau+DZCX4Nh7bcJvi7A+eLl8Yn208F1c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pkNzc8LrLNY0RGoc0+DIaQQQs5dSV4Vg0TFMxrYC86x+pdTaHv8O489Ifm9jjKUnH
	 XGg7yukETowpkg4Lx/PxGqZ8STRlXFNtZO5VC5f9ZhMYuuPIRTub0YdFHdIei02U5F
	 IvAUsiwoyZvW2cNLC+F1zS0bGq5I+vhwXd7cqQ/x4wqxnWs9QyGbutlESjvlQ5EhSr
	 8bRhdClQrIbQIjWUmd6Smm2jOo2vdNgiHfLTatCCXtUOdOjxNfHc0G/3/VMy9vsz7P
	 AMpWxe7tBjLr9eOpVeeD4d5509VThPTFo4T11pHcfz7VS7AJNmNWSvIRSdVSp+MDso
	 1iPZbjpzu58IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFDCC60616;
	Sun, 13 Dec 2026 15:18:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7080525E
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6D91F60618
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id me0ozH4YOA-T for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 15:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5668C605DA
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TPJAQ5D4
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5668C605DA
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9BAB7612A0;
 Sun, 13 Dec 2026 15:18:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60D71F01567;
 Sun, 13 Dec 2026 15:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797175080;
 bh=dkQ23XxkPvgFau+DZCX4Nh7bcJvi7A+eLl8Yn208F1c=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=TPJAQ5D4A6Gg8eluXVQjPobU4VagHM8ySBPApv8dTkfq0pM9VjYYxgW7wwL+/F991
 yA84GDU1MWQroiLZr1Y7pOmujYkACmFNROb7noSQM98XhTS9mjVSqBWF2OQ4XVL6+u
 K4OfVrJnF1VJWB033ctrCoEzmqOe6Ycfo4toA7ae+BlC/RNjhLeKiw+6EKcODugLy5
 ZPFHOyrNnBtRhWZ+QLAiJScJhSh7aCGFfRpfCQTOl4rBLfGQx0y6Gsi+Nwz1nAg4L3
 77yy46yMm3tR6RIDbWiLRUGvJ/Rn9P6/KYlJ2xNAWFc1YEvAbe057daXmq8PpK+KrY
 yhnM/NmP1MCfw==
Subject: Re: [PATCH net v3 04/10] ice: restore the default XPS map after a
 netdev TC change
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com, 
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:17:58 +0000
Message-ID: <179717507845.3136.2157289841928081527@kernel.org>
In-Reply-To: <20261209143152.1367868-5-poros@redhat.com>
References: <20261209143152.1367868-5-poros@redhat.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The comment in ice_cfg_xps_tx_ring()
  (drivers/net/ethernet/intel/ice/ice_base.c:275) still says "We only…

--

ice: restore the default XPS map after a netdev TC change

This commit clears ICE_TX_XPS_INIT_DONE on every Tx ring in
ice_vsi_cfg_netdev_tc(). It also moves the ice_vsi_cfg_netdev_tc() call
in ice_vsi_open() ahead of ice_vsi_cfg_lan(). The default XPS map is then
programmed after netdev_reset_tc()/netdev_set_num_tc() have dropped it.

> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
> index 910951a179502..c54b87e2ce470 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> @@ -3267,6 +3267,12 @@ void ice_vsi_cfg_netdev_tc(struct ice_vsi *vsi, u8 ena_tc)
>  	if (vsi->type == ICE_VSI_CHNL)
>  		return;
>  
> +	if (vsi->tx_rings)
> +		ice_for_each_txq(vsi, i)
> +			if (vsi->tx_rings[i])
> +				clear_bit(ICE_TX_XPS_INIT_DONE,
> +					  vsi->tx_rings[i]->xps_state);
> +

[Severity: Low]

This isn't a bug, but the comment in ice_cfg_xps_tx_ring() in
drivers/net/ethernet/intel/ice/ice_base.c still describes a one-time
initialization:

	/* We only initialize XPS once, so as not to overwrite user settings */
	if (test_and_set_bit(ICE_TX_XPS_INIT_DONE, ring->xps_state))
		return;

With this clear_bit(), the bit is reset on every ice_vsi_open() and on
every TC/DCB change through ice_vsi_cfg_tc(). The default map is written
again each time the netdev TC/XPS state is reset, not once. A user-set
xps_cpus map is also replaced by the driver default after ifdown/ifup.

Could the comment be updated to say the bit is reset whenever the netdev
TC/XPS state is reset?

>  	if (!ena_tc) {
>  		netdev_reset_tc(netdev);
>  		return;
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 3824823a499cd..5a4afb2667020 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7499,6 +7499,9 @@ int ice_vsi_open(struct ice_vsi *vsi)
>  	if (err)
>  		goto err_setup_rx;
>  
> +	if (bitmap_empty(pf->txtime_txqs, pf->max_pf_txqs))
> +		ice_vsi_cfg_netdev_tc(vsi, vsi->tc_cfg.ena_tc);
> +
>  	err = ice_vsi_cfg_lan(vsi);
>  	if (err)
>  		goto stop_tx;

[Severity: High]

This fix relies on ice_vsi_cfg_lan()->ice_vsi_cfg_txq()->
ice_cfg_xps_tx_ring() running after ice_vsi_cfg_netdev_tc(). Does that
hold on the PF reset path when ADQ (tc mqprio in channel mode) is active?

ice_rebuild() reopens the PF VSI first and rebuilds the channels after
that:

ice_rebuild()
  ice_vsi_rebuild_by_type(pf, ICE_VSI_PF)
    ice_ena_vsi(vsi, false)
      ice_open_internal()
        ice_vsi_open()
          ice_vsi_cfg_netdev_tc()    <- clears ICE_TX_XPS_INIT_DONE
          ice_vsi_cfg_lan()          <- default XPS map written, bit set
  ice_rebuild_channels(pf)           <- ICE_RESET_PFR only
    ice_vsi_cfg_tc(main_vsi, main_vsi->old_ena_tc)
      ice_vsi_cfg_netdev_tc()
        clear_bit(ICE_TX_XPS_INIT_DONE, ...)
        netdev_set_num_tc()
          netif_reset_xps_queues_gt(dev, 0)   <- all XPS maps dropped

ice_rebuild_channels() reaches ice_vsi_cfg_tc() when ICE_FLAG_TC_MQPRIO
is set and old_numtc != 1. ice_vsi_cfg_tc() does not return early,
because mqprio_qopt.mode is TC_MQPRIO_MODE_CHANNEL.

Nothing after that in ice_rebuild_channels() or the rest of ice_rebuild()
calls ice_vsi_cfg_txq() for the main VSI. That covers the CHNL VSI
rebuild, ice_replay_vsi(), ice_cfg_chnl_all_res(), ice_set_bw_limit() and
ice_vsi_cfg_rss_lut_key().

After a PF reset (for example Tx timeout recovery requesting
ICE_PFR_REQ), would xps_cpus then read all zeros on every Tx queue until
the next ifdown/ifup?

The other ice_vsi_cfg_tc() callers look fine:

- ice_setup_tc_mqprio_qdisc() ends with ice_ena_vsi(vsi, true).
- The DCB path sits between ice_dis_vsi() and ice_ena_vsi().

ice_rebuild_channels() seems to be the only caller that changes the
netdev TCs after the VSI is already open. The kernel-doc for
ice_vsi_cfg_tc() also expects the queues to be quiesced when it is
called.

The subject says the default XPS map is restored after a netdev TC
change, and the commit message names the ice_vsi_cfg_tc() path. Could the
default map be reprogrammed after ice_rebuild_channels()? Alternatively,
could the channels be rebuilt before the PF VSI is re-enabled? No later
patch in the series appears to touch this path.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
