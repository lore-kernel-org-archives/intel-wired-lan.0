Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760ED606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 10:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0lFuKgvz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2OoUz1C
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BFC7405C0;
	Tue,  8 Dec 2026 10:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhsIjQm3t0tb; Tue,  8 Dec 2026 10:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73F16405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725328;
	b=fsYg1ERJv/cw61cusMSn84lH5otTVpC8yGcVD1Fac6/HiwLlVGXJgBznli4cOCxCjGvK
	 j1YSPkREI79MZgfJn5q/uLQr61ji9kvFeMhrZQ8mYTTGpY7YEpVJzPEmtvwbPzrPCdq17
	 QumQ+XYp/tWMfv+0Df7x0ldgkSwF9wWs5KeDVpKxi/NLrym05ZWFcVa/JSBrAH/xeyWUu
	 Q4qmBgEVyabvxpTrmqlxNzntqzi1iNNae/BFGi9E4Uu/RLUIfqsjIhoBzb8tIMmsgs1G1
	 I3p1ZfLPjENN4LdZzWa1Cu4PhKZpN6Z2FNvT8QezuhPu8v/ZsmDL+Dlig813h0SpiAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725328;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=e7gO2oyKg/bgQMWqMeuguTECfCDco2ZG6sWXe6eK7RY=;
	b=S6ViOVu1EM3U+Ond6L+w79u/ASx/Gv2pyCDjfrtEftH+TIszE3+3X1uXihhKiBf6Ogvl
	 X/FcRFl31CezzwpYaVV1uSj+XazU71sak2kqSNDDEPo+/+k4fwjpnlbr2FV7cGceXeGKd
	 ujPYB9T8zCP+WwRDn4lROMdeSLFn8QE8mC97VlBwywXBxDGeUxXaOKyltZmtjJrl3PQMy
	 46dYbQ3uZ1c5mpaXlyiVnExLS2iupjgBY+CUPOInqZ8K5lelfV2w0KCkwmg2luiXeDBvx
	 RwTrduRxL16qDYVlA3qp3De/qq635REE6494I/fGP9xWxMgK79MEPIQPusKoDFJLyDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2OoUz1C;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796725328;
	bh=e7gO2oyKg/bgQMWqMeuguTECfCDco2ZG6sWXe6eK7RY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0lFuKgvz73fvagmNCMSZgTSUTbj51yfrLMRIZ3mcw5Pb/nvdJRFEBGlDZhhVnfMI2
	 7B/JP5JO5O6gZKljPaKUom6yM9XI3ggwjGsf+D3GwFrbEbsAw5rNahYqM+CZDTkz/r
	 YBzI8nFt2i0iozixeQo+OBRuDB8ASTHq+eMUEY6OY7v+Pl8MYckj8ZmppISUT9QTd4
	 oQZKD5l1NJoIP3gy6TikuQpB6yolAqinelcQEODAUHqgNJ7ktI8R5VcAnNqYoBEaF3
	 qK2X/CZ4WK+vM6HsVzN3X6jVsyV7e5OBOdY24gMcH3KxLbmXkMEK7CfO2uTivaDJdd
	 lbLhqgDT5hJWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73F16405AA;
	Tue,  8 Dec 2026 10:22:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 765132BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 745B4405B7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUMlYNa4Cyik for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D92B40598
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=A2OoUz1C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D92B40598
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E01A84192E;
 Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D661F0092B;
 Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725323;
 bh=e7gO2oyKg/bgQMWqMeuguTECfCDco2ZG6sWXe6eK7RY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A2OoUz1CVtsH3Rnob0LynJcZC4ODV8oaRo7i6+9INLpLdXWW9NFcsQm0c5mfmmMCY
 Oocx/r2zspF4D7/giCwT7nhATZDNlsl+osp3J+ozWzldH8Mi/EWcceC6PIlQKLhM0N
 9hRJFpiKk/aL7ZvoJoJy4pF0l11qqQPp3YVpdHI2Wn0ovPfLuT+htpB5HGUIddFRkN
 mgfhPt9XYbkj8eRviySRt6zJ5hWDQk0j2zP5hYoXDWBG4jOesqQkvSqb6Wr0ZdiWyk
 1Gr91jDYcjMUC37+ZFeI0VNvLGYr0TLDQHAGfE/8m5YIkuJ5WQAieXFEktsX4rwPQL
 eYP6fmYIucJzg==
Message-ID: <sashiko-outbox-256174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-10-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-10-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:03 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_setup_mc_magic_wake() before ice_unload() races with
  MAC and WoL
--

commit b7b70997d470305d03eee2b390e1dc110c96347f
Author: Petr Oros <poros@redhat.com>

ice: program multicast magic wake before tearing down the main VSI

This commit moves the call to ice_setup_mc_magic_wake() in ice_remove()
earlier, before devlink teardown, ice_unload(), and ice_deinit(), so the
main VSI and its netdev are still present when programming multicast
magic packet wake.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index bbc20f362c440..0d5ab4b9768c1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
> =20
> +	ice_setup_mc_magic_wake(pf);
> +
>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[Severity: Medium]
Can calling ice_setup_mc_magic_wake() before ice_unload() allow
ice_set_mac_address() to overwrite the firmware WoL flags?

During ice_unload() -> ice_unregister_netdev(), NETDEV_UNREGISTER runs
while ICE_DOWN is still clear.  On a bonded interface with a non-permanent
MAC, __bond_release_one() restores the permanent MAC via
ice_set_mac_address().

Because ICE_DOWN is clear, ice_set_mac_address() sends
ice_aq_manage_mac_write() with only ICE_AQC_MAN_MAC_UPDATE_LAA_WOL,
clearing ICE_AQC_MAN_MAC_WR_MC_MAG_EN and
ICE_AQC_MAN_MAC_WR_WOL_LAA_PFR_KEEP.

While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),
which is a data race with eth_hw_addr_set() in ice_set_mac_address() and
can read a torn MAC address or lose wake flags to a concurrent MAC change.

Similarly, checking pf->wol_ena before ice_unregister_netdev() while
ice_set_wake() reads it afterward races with ice_set_wol(), leaving
firmware wake state out of sync with PFPM_APM and PFPM_WUFC.

Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
and before ice_decfg_netdev() frees vsi->netdev would avoid both the
NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D9
