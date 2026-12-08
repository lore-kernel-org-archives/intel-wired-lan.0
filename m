Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF87B60A2619
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 22:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cUquOEJ2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVwx6jCE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FC5660ABA;
	Tue,  8 Dec 2026 22:22:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vF_hGI1PITGP; Tue,  8 Dec 2026 22:22:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78B3660AFC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768571;
	b=rHbNSc9zLsuSdUywtMnDJpvMQgpSBCtGXEGbzv8wK2UlX/xQrd7vEu8dGfKlRN/sYRSG
	 eW+FTURQ2r0RuU3PVo9VmSySKNrgzjAGbPia1JmLwW4eutTQCf5FZXt9LzuUKXN9q61Zn
	 W5XBUJVn5Xkf60DkAs/WrTUr2frCEVUis9AQumQLSjaad6+Rz5aE9xKey/DzC5USZkzEj
	 h20blorgr0Nx1rQTj6L2TMFr2YKiLrgvPlekYyKeQJ+X3dHGDAUgzs8MdkURJ+SAJrKx3
	 Y2Zrka/3qRuxpu2b9CQGWmteTQ3wJhvxE9dkk5UEHzJkRRjmZBI2vLjjNbz1fSJ/bHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0a9idCTVOg7K5jCXyusgZbyvRzKZVqWbT3AaQFE0gPY=;
	b=KrJM/+PXeaZ09aij062YUkaIqrCWdysPKG7Y19FPES5b0aLMHyfrf7+sm+16KRDGMu1r
	 pp9dO3SJUlIHYLypny8LRDRVetT8/jxzzduf/oDEL3gz0MU8VmKihtTUXcL/UmncVXKCJ
	 RWbmx/VnAGB345IGxqRdbkqJ2apYUPhOzJo8Wfc0PXrX7hN4Ypbf9iMYhumkmznzMFjT/
	 cBtgijH3xQVSoKKAotI2gKs8tSbY6S/bN0wAKkAEVFXF9kjWRCkAspM2vICPk5e+dj132
	 Ekdm8BBezn7BoXA3zQmrT1KfiIak8Rrnmp7nnKmfkBpc4m4amTBWXzKfh+lIdwS0WUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796768571;
	bh=0a9idCTVOg7K5jCXyusgZbyvRzKZVqWbT3AaQFE0gPY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cUquOEJ2tG6RhWeuzX+9Zo70D//BqDbp9/KXAdGgeOGaYBZ59hRBbwbgqYV5GAJdR
	 lRsB0tqrZq3iPkwCgPA5tfE32DNsgJE/1w9kbovU1rGvnuRoehglu4oe17R1pI6mQC
	 vctq9vdvqvXVcNr4AYysU3virgh5E/TH2odnQCVj9fSv5D1p1tycPi2cwp75cJr/6R
	 gL9yLKD07tI/+tNoROq4xu2ts1eOQ6nkvbeifNhy4ibqswyE5aviaYf+k3WDvPmTeC
	 qKk3WIV+JsUbzbJlBnFbbYX2fk5z6ny/cvYCDzpQJgUaWHDt8VJLrJZzIT755d09ZD
	 CH9WkVQzIstGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78B3660AFC;
	Tue,  8 Dec 2026 22:22:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 081BF1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE2208103B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MbH8_oMsMMno for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 22:22:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1120D81036
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dVwx6jCE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1120D81036
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95779409FC;
 Tue,  8 Dec 2026 22:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102071F00936;
 Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796768567;
 bh=0a9idCTVOg7K5jCXyusgZbyvRzKZVqWbT3AaQFE0gPY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=dVwx6jCEXLa0Kk3Z9t5GEMdo04g5g7PTq8PFlNbI+SiiSPxQ0JZJ7VpKwRDjkbrU6
 gcXZ7yqblD2/IfjorX8s/vDNtU/CCYFI7GPtsOw+2yDiPqb4wqjf5GJcoc5X6zhYDT
 yrVojVhnT/TbVEm6c6lC2CZjLSugX0Y7VUiYZzP+iVU9nnLve8Xn6oheKoQrW4kMlg
 ftBUvfv49bJRw134cuDfJwC/nGOygVXOvOUBdaokHEjT3a/lA33pdjj1EILXgITs8G
 wQlal94lPqmAOBXUn+tSljlYra9asL5/e8GqFBkY5yUVdyK+TYhxEYvdZg/TGrqNav
 mexrh/UsZZbHg==
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before
 tearing down the main VSI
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
Date: Tue, 08 Dec 2026 22:22:45 +0000
Message-ID: <179676856564.3148.17705932843715031405@kernel.org>
In-Reply-To: <20261207102028.1027184-10-poros@redhat.com>
References: <20261207102028.1027184-10-poros@redhat.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves ice_setup_mc_magic_wake() in ice_remove()
  (drivers/net/ethernet/intel/ice/ice_main.c:5397) so it runs before…

--

ice: program multicast magic wake before tearing down the main VSI

This patch moves ice_setup_mc_magic_wake() in ice_remove() so it runs
before the devlink teardown, ice_unload() and ice_deinit(). After commit
5b246e533d01 the call ran after pf->vsi had been freed and returned early.
The goal is to send the Manage MAC Write command again, using the current
netdev address.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index bbc20f362c440..0d5ab4b9768c1 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -5394,6 +5394,8 @@ static void ice_remove(struct pci_dev *pdev)
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
>  
> +	ice_setup_mc_magic_wake(pf);
> +

[Severity: Medium]
In its new position, ice_setup_mc_magic_wake() runs while the netdev is
still registered and before ice_deinit() sets ICE_DOWN. Can a later
ndo_set_mac_address call undo the WoL setup that was just sent?

Before 5b246e533d01, ICE_DOWN was already set at this point, so
ice_set_mac_address() returned -EBUSY. Now the only guard is this:

ice_set_mac_address() {
    ...
	if (test_bit(ICE_DOWN, pf->state) ||
	    ice_is_reset_in_progress(pf->state)) {
		...
		return -EBUSY;
	}
    ...
	flags = ICE_AQC_MAN_MAC_UPDATE_LAA_WOL;
	err = ice_aq_manage_mac_write(hw, mac, flags, NULL);
    ...
}

Neither condition is true between this call and ice_deinit().

This does not seem to need a userspace race. Take an ice port that is a
bonding slave and whose dev_addr differs from its permanent address. On
remove or shutdown, this path runs:

ice_remove()
  ice_setup_mc_magic_wake()
    ice_aq_manage_mac_write(MC_MAG_EN | UPDATE_LAA_WOL | WOL_LAA_PFR_KEEP)
  ice_unload()
    ice_unregister_netdev()
      unregister_netdev()
        NETDEV_UNREGISTER
          bond_slave_netdev_event()
            __bond_release_one()
              dev_set_mac_address(slave_dev, &ss, NULL)
                ice_set_mac_address()
                  ice_aq_manage_mac_write(UPDATE_LAA_WOL only)

Suppose the firmware applies the flags of each Manage MAC Write exactly as
given. Would this second write then clear multicast magic wake and
WOL_LAA_PFR_KEEP? The PFR in ice_deinit_dev() would then drop the setup,
which is the failure this patch is meant to fix.

Any CAP_NET_ADMIN user changing the MAC during unbind opens the same
window.

There are two smaller windows here as well. This copy in
ice_setup_mc_magic_wake() runs while the netdev is still registered, and
it holds neither rtnl nor netif_addr_lock_bh():

	if (vsi->netdev)
		ether_addr_copy(mac_addr, vsi->netdev->dev_addr);

Can it race with a concurrent MAC change?

Also, pf->wol_ena is read here and then read again later in
ice_set_wake(). Can ice_set_wol() change it between those two reads? That
would leave the PFPM_APM and PFPM_WUFC settings out of step with the
firmware MC magic and LAA setup. Before this patch, both reads happened
after unregister_netdev().

The commit message says the call is placed "as it was done before that
commit". Since ICE_DOWN is no longer set at this point, does something
else need to block MAC and WoL changes between here and ice_deinit()?

>  	devl_lock(priv_to_devlink(pf));
>  	ice_dealloc_all_dynamic_ports(pf);
>  	ice_deinit_devlink(pf);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
