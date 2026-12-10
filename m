Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EA4606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=41xjshLc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5HM4bmR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80A9E60A8E;
	Thu, 10 Dec 2026 14:33:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7_lMsCZB6jCY; Thu, 10 Dec 2026 14:33:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADC5D60A4D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796913221;
	b=nmd6vrEZftB9l/aHhrgt1XMNvblSE/BCIvrTX/+6zqNCNmZAn1KecOzADpBuxPrHGPH0
	 gRF2VtGkEIBYITwX8bW4BLyXrginbUtNn3zjVXZVTmPX7K4/HDZqSUr7Klo0vkZMco5FG
	 NAGezDBf5SfcVFFLwF3GVOegj02m9ZPfzcWVWxP8LRDw92vYCfwA7CA1WIQD7xUwiNSMl
	 tD29YYvnm89V6z+TW3ydRZlqPvxbAWt+K4CZUxgdZJzotGYOTIorYGMCc/LhLukbwtZgx
	 uD4wepEJMYuXy0A6Xbots45qbQD3iBwOoOGlEsIR6dWScpiLvv1KkdT9lDsbBkhsaoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913221;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=+u4xYcirJfyr2cJJegupfNLFFBP964HvgdcGKscfl6g=;
	b=OFpQK6BXhmreAO8aEdzn6F10EWw55b6q3Vl/VQm0kbDaT9YDdY0UWMumiEDZJ9YqLQQp
	 OBx1E6AfunINaLd/FA/g8ga5Kk7/fPElI9A24fMFYa4CXj5rD+3Q+qZZ1D/ZlxycQ0rn2
	 DVewmEcI+i9367nhKtl/6JVNzBnaDdvkrSVsaRm/yja0uPcegMGK/S9VGDh/gEmZHVZCx
	 7RAqwVbxBOfgUxU2iOwpQqlnC1Jz0se5cCGy1l1OvQdnKwfvFDyhCSNcmHeC+hLaU1d1v
	 yL9uOlVB1gRkA3Lsxh0mzSvt/Lln4KTpz4Kz7uf7hWY2kBXIVDFGq+6LzXG/FfNFI5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796913221;
	bh=+u4xYcirJfyr2cJJegupfNLFFBP964HvgdcGKscfl6g=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=41xjshLc+wBuv+5DTGU97nyJXY/7vn6Wi4hSGRovwV/lpgaAMcM9lcd4ew/zd0Fmz
	 CPevcRClS2srcNF7/+Sq6d/MfBXpt4NTj4/ya1JTsCWTtNQcJtvEOCyvZxbE5N/vEF
	 3EyexBgqywLbdTUs2+OysNOwk1EWoiUuk6ToLGr3nss7Id82m5DAgg3hDqzj471+LA
	 gkBTkpLejozCLRg2xvyoCe3kNpvry44qyLDEHFpeeRh6Iq5yiIiUTD+8VDc767B8gf
	 ef5Ru3Hf6/Rr+jLwgV4PQbsQeugB1aBOp8h8E6Q/rsNJyPPSCNpdf+yzRx0MQUg5j1
	 raMVXl58WvYTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADC5D60A4D;
	Thu, 10 Dec 2026 14:33:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EF17C317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A739B4047C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ZacFV9yvzBG for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA106403F4
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=P5HM4bmR
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AA106403F4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E792145576;
 Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE99F1F0092B;
 Thu, 10 Dec 2026 14:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796913215;
 bh=+u4xYcirJfyr2cJJegupfNLFFBP964HvgdcGKscfl6g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P5HM4bmRn3qID1ZY5nImnZ815Q/VILG7TzG7xKaXRtoErTpp/J4I1Pf0WAYGVFDap
 Ub3WGv2isBop4q7T1taYeJSkc9CxZhruRmPao/4hFyzqwG1CCESZZSy6VCe3kRh3dt
 DL1/stBkyQmLO+tXbBIyxbfwwgfdxSBSWRfnbyfAhjmlZ7XYPvn/SF7rtvA3+/gM8c
 wIYyeEp++imU/PpyBel0O7cmklTMOHqOswok4A7/accGiojlaxoUcnqBQawS93pEj0
 DYQQsLVIHIMLXql1ktH3LNBVVO5n4qM3rWs3bh0cWRcTR5W4Rj6p84Lv8kXNb0FnqF
 PujQ0rJ5Obp3Q==
Message-ID: <sashiko-outbox-261298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 09/10] ice: program multicast magic wake before
 tearing down the main VSI
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-10-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-10-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:33:35 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_setup_mc_magic_wake() before ice_unload() races with
  MAC and WoL
--

commit d816711f38bddc61499fcf5c2604682ade37a725
Author: Petr Oros <poros@redhat.com>

ice: program multicast magic wake before tearing down the main VSI

This commit moves the ice_setup_mc_magic_wake() call in ice_remove()
earlier so it runs before ice_deinit() frees pf->vsi.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index ea2bac7df4ac7..c698d8bfa79f1 100644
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
Can calling ice_setup_mc_magic_wake() before ice_unload() let netdev
teardown or concurrent userspace callbacks overwrite the firmware WoL
configuration?

At this point vsi->netdev is still registered and ICE_DOWN is clear.
When ice_unload() -> ice_unregister_netdev() fires NETDEV_UNREGISTER,
a bonded slave with a non-permanent MAC calls ice_set_mac_address()
via bond_slave_netdev_event() -> __bond_release_one().

Because ICE_DOWN is not set yet, ice_set_mac_address() sends
ice_aq_manage_mac_write() with only ICE_AQC_MAN_MAC_UPDATE_LAA_WOL.
That clears ICE_AQC_MAN_MAC_WR_MC_MAG_EN and
ICE_AQC_MAN_MAC_WR_WOL_LAA_PFR_KEEP before the PF reset.

While vsi->netdev remains registered, ice_setup_mc_magic_wake() also
copies vsi->netdev->dev_addr without rtnl_lock() or
netif_addr_lock_bh(), racing with concurrent ice_set_mac_address():

CPU0                              CPU1
ice_remove()
  ice_setup_mc_magic_wake()
    ether_addr_copy(...dev_addr)  ice_set_mac_address()
                                    netif_addr_lock_bh(netdev)
                                    eth_hw_addr_set(...)  <-- data race
                                    netif_addr_unlock_bh(netdev)
                                    ice_aq_manage_mac_write()
                                      <-- overwrites WoL flags
  ice_unload()
    ice_unregister_netdev()

This can read a torn MAC address and lets the concurrent Manage MAC
Write clobber the firmware WoL flags.

Similarly, a concurrent ice_set_wol() can toggle pf->wol_ena between
ice_setup_mc_magic_wake() and ice_unregister_netdev(), leaving firmware
multicast magic wake out of sync with ice_set_wake() and ice_shutdown().

Calling ice_setup_mc_magic_wake() after ice_unregister_netdev()
completes and before ice_decfg_netdev() frees vsi->netdev would avoid
both the NETDEV_UNREGISTER overwrite and the concurrent netdev/ethtool
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D9
