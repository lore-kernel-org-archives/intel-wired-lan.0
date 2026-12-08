Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15250606A69F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 22:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IwKgm3Iq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo+PQOKc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA19060AEF;
	Tue,  8 Dec 2026 22:22:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RhgPnT8HeyKm; Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C922A60ADE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768566;
	b=LX6cgyR2lwQWv0jBebEE0K+YhoaMwt76U1UoDO9xp9LPqc9MYWk/JxjMP+gNQQ2WyPrQ
	 +f09MMEKSPo762xtr6XIYIIUcHMtvGO37wUTnxodZ2+Is/6sgn6xnbQiG0S1xg0cl1eWw
	 nKuausX0lGF/uW3X0dmYoDwq7bSK29Sd3RpNCdHYZ6Ch7nxC9st944l1NQv5HRSb5Mu6U
	 jzdVGEDYRbpzcyY7qdcHl9XdtaenZ5LblaRJtneO0lweRjLgLiCXJGhmcOCLplpkjdrtD
	 LtJudJJLucNWxWlA4bfSk2IDMJ+A5AqbZmaof2GWJHDsFOQtoqYNU1zfO9aymbHKdZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768566;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=00UZXB84DId7mUa3uHg2PUkd9yjpdKZ/nVvxNCrruGw=;
	b=YG6fgLiwWt5kQ/LL3qFpNNB6othLeUKO345y117t1mNikeZPxc2rrlFjS7sGvsTyPbSU
	 /eCUVMy4FovZp+wuvVdeMS4ynlVu4Utx9fTa3MkMIRfiLhmJnfe6Li9ofLMJMLtw0zeRT
	 1dtXnmzs8b/S2JKEoZnh62oVFsVWY1VbyK4UFMONyN8vkcs95qIVQSKcDi9y0s3/DCGPD
	 jEs8plYLDN3YTIfaf6bXeH2/uLNaIt7bHd5xy65Yp8/fxEMzhaVW0f7bSxSvqcW9P0oKg
	 IZe+/1aZWLxBpKTpCbq/q/s2Z4ZpwaPHcLypj9/kIdBqg5yo2Vz4iK/aoj1RkQGtxwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796768566;
	bh=00UZXB84DId7mUa3uHg2PUkd9yjpdKZ/nVvxNCrruGw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IwKgm3IqDKzlxoH6fp7nFSlSddw/1UXSbH3v9NjPYvw7IfVn1Xdpqom7rgxRIlglk
	 xK6NC5bTr5Vv7I5/My8qJC8dB7s7qoSC4N6kFn/BZC3E9+qi/19vSlL/oW6czQ9R8G
	 yqTQjn9pdlzXLB3UrNRtMY2r5PxZVMJeJG7eHhN11K89rODBSSPQSNTVJapMW/fO72
	 WsocjEmnzpDMIXHUfI8WufbUch6NvxS4X3fybfDi87g2MpwwT+315x43LxP8df79Ef
	 iAtA4vPpDMdYCH5mA9vZuwwWRsFsAE7g0Xovb3TqWhw/NlCKGTWMLwDjX7zkK9iobc
	 Nd85BrJLPTmXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C922A60ADE;
	Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DB321C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 13E728103B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2qESOMX0RrSy for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 22:22:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0674181036
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Zo+PQOKc
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0674181036
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7FA0660F0F;
 Tue,  8 Dec 2026 22:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD6E1F00A12;
 Tue,  8 Dec 2026 22:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796768563;
 bh=00UZXB84DId7mUa3uHg2PUkd9yjpdKZ/nVvxNCrruGw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Zo+PQOKczb4jCKwW4LjyCtK84eIWDs1+Ui6X2Z/S1aYRwv2OOma+hBBcC3FTkZnQG
 A072a3jA/DkauDNmxcKCvlYiOxBlET8yy6+fMbOJGDgWUb9s5zivRipFdcHEJHW2mQ
 03Eo465tvLOP3bY1c0icWkz+2O+AXMBVr2e30ygPovog/Kb4NFQ8xqyt7Lw2w0SZWo
 1tPDpGgmZutASyEPcb7P5HQ07KzLKJqSuy4o//cu6QRY/kFyNxz0l1nEPkAxCjCvB7
 aHnUHMnY1m+5yulC24eh3vKurhrK+8hktj5/HEIL2aFGxt9T4983BltVR5Lk70ZntJ
 yl6tjA5ntpBrg==
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a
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
 aleksandr.loktionov@intel.com, ivecera@redhat.com
Date: Tue, 08 Dec 2026 22:22:41 +0000
Message-ID: <179676856117.3148.11295217091039416316@kernel.org>
In-Reply-To: <20261207102028.1027184-5-poros@redhat.com>
References: <20261207102028.1027184-5-poros@redhat.com>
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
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

- [High] The fix leaves one ice_vsi_cfg_tc() path broken: after a PF
  reset (ICE_RESET_PFR) with ADQ active (tc mqprio in channel mode, so…
- [Low] The comment in ice_cfg_xps_tx_ring()
  (drivers/net/ethernet/intel/ice/ice_base.c:275) says "We only…

--

ice: restore the default XPS map after a netdev TC change

This patch clears ICE_TX_XPS_INIT_DONE on every Tx ring in
ice_vsi_cfg_netdev_tc(). It also moves the ice_vsi_cfg_netdev_tc() call in
ice_vsi_open() so it runs before ice_vsi_cfg_lan(). The goal is for
ice_cfg_xps_tx_ring() to program the default XPS map again after the netdev
TC reset has wiped it.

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

[Severity: High]
Clearing the bit only helps if a Tx queue config runs afterwards. Is there
still a path where ice_vsi_cfg_tc() resets the netdev TCs on a VSI that is
already open, so the XPS map ends up empty anyway?

This looks reachable after a PF reset (ICE_RESET_PFR) with ADQ active, i.e.
tc mqprio in channel mode. In ice_rebuild() the PF VSI is reopened first,
and with this patch that programs XPS:

ice_rebuild()
  ice_vsi_rebuild_by_type(pf, ICE_VSI_PF)
    ice_ena_vsi()
      ice_open_internal()
        ice_vsi_open()
          ice_vsi_cfg_netdev_tc()     <- bit cleared
          ice_vsi_cfg_lan()
            ice_vsi_cfg_txq()
              ice_cfg_xps_tx_ring()   <- default map written, bit set

Then ice_rebuild_channels() runs on the main VSI, which is still open:

ice_rebuild()
  ice_rebuild_channels()
    ice_vsi_cfg_tc(main_vsi, main_vsi->old_ena_tc)
      ice_vsi_cfg_netdev_tc()         <- bit cleared
        netdev_set_num_tc()
          netif_reset_xps_queues_gt(dev, 0)   <- XPS maps dropped

On PFR, ice_prepare_for_reset() keeps mqprio_qopt in TC_MQPRIO_MODE_CHANNEL
and keeps ICE_FLAG_TC_MQPRIO set. Because of that, ice_vsi_cfg_tc() skips
its early return:

	if (vsi->tc_cfg.ena_tc == ena_tc &&
	    vsi->mqprio_qopt.mode != TC_MQPRIO_MODE_CHANNEL)
		return 0;

The rest of ice_rebuild_channels() rebuilds the CHNL VSIs, replays filters,
and sets up ITR, the bandwidth limit and the RSS LUT. ice_cfg_xps_tx_ring()
is only reached through ice_vsi_cfg_txq(). That runs from
ice_vsi_cfg_txqs() and ice_vsi_cfg_single_txq(), and neither is called on
this path.

So the netdev comes back with xps_cpus of 0000 on every queue. That is the
symptom the commit message describes, reached through ice_vsi_cfg_tc(). It
stays that way until the next ifdown/ifup.

The DCB path and the ADQ mqprio setup path seem to work only because they
close the VSI before ice_vsi_cfg_tc() and reopen it afterwards.

Would it make sense to reprogram XPS after the netdev TC reset when the VSI
is already open, rather than relying on a later Tx queue config?

>  	if (!ena_tc) {
>  		netdev_reset_tc(netdev);
>  		return;
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 2857f83fc5ef7..d06bd5f28509f 100644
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
>  		goto err_stop_tx;

[Severity: Low]
This isn't a bug, but with this ordering the comment in
ice_cfg_xps_tx_ring() in ice_base.c no longer matches the code:

	/* We only initialize XPS once, so as not to overwrite user settings */
	if (test_and_set_bit(ICE_TX_XPS_INIT_DONE, ring->xps_state))
		return;

Every ice_vsi_open() now clears ICE_TX_XPS_INIT_DONE and resets the netdev
TCs before ice_vsi_cfg_lan(). That happens on ifup, ethtool -L, rebuild,
and so on, and also on every DCB TC reconfiguration. Each time, the default
map is written again, so user xps_cpus settings are replaced with the
defaults.

Could the comment be updated? The kernel-doc for ice_vsi_cfg_netdev_tc()
also doesn't mention that it now resets the per-ring XPS init state, even
though ice_cfg_xps_tx_ring() depends on that.

The commit message carries a Fixes: tag for 122045ca7704. Should it also
say that user XPS settings are still lost on every down/up? Before
122045ca7704 they survived close/open, so as written, a backporter can't
tell that 122045ca7704 is only partly undone.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
