Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE0606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jAgnu1p2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY4/sRWc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E9CB60DA3;
	Tue, 15 Dec 2026 19:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HQlFDc-9PpmG; Tue, 15 Dec 2026 19:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1FF1F60DA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797363242;
	b=fhCtDYapOpnMCruMuVfW/vCqz7tquFdqpaJmFBY/HXq3fpkgKd9D+q5H+/pxbDaQ2V3e
	 Qnjyf3e/HWt20RV+RLJHZ1ikrNjgRwAv24yNTkI7mwPXM23GTSH4N8ScqrHNRz84G4gXG
	 6Ljdtl9rXncDUDv/gnxN/2XsEc+64w5FhK8DRvdxiulpvDEP8Nj3LspPpP98HiiDefBf8
	 oHwRxek5dA9xb68U6CJlxHt9Eo/q76wv/AGUdkyn9pk4gyzKjq6cGZCGfSDudabL/tcdD
	 a1BJPAg1CBFeTfoNpHlGIfXgyt4UGhg5U1UTF6p6bPryD3x9sm+PnJ+slL07LT9PMSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797363242;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=gS4hYvihVltCkwKL/IWj/teXKphWYNFLIfGy0gapSj0=;
	b=Bj1iA/Tx1oLY8RbSiyV0+kjRNHHBkZ72IsGlHdnZ/XF0FHeQGuIG4cBFZ6fTBhe23i5d
	 1iN/yCpOoAkPXbn5DVzQ8rHXeIjZJ6842BiaUAcyK7kZpj8wLFXROJMOPo6m9xatyr86B
	 hNrMw8jfXf54Vv2s7GFL2gACiZrc9Bb5CjGSNMJ+ejIJMQhIysRXzhfoUPdaqXHLOvq5z
	 wtcXvaZGoBmWMknAQtuv5XTFLXP+5Iue4mcCASBjl/8r7ITP+U7BV3lRtv0Rv/c8kGrF7
	 BfDmh63bjt+xuOhN6HFzIhjEsYftwxY1Fukaklk7nX9VIN6hi2GObwPZsRjO03azJEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797363242;
	bh=gS4hYvihVltCkwKL/IWj/teXKphWYNFLIfGy0gapSj0=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=jAgnu1p2g7eSmVQOArpRfZ/3P4SSs86IGBCvRitShcLmO1Q1PzwgLFZkPxrKG2Y5S
	 rsAUtZBCKklm1LW4EtmEKgK2Obs7xfPa8pTCqn2P4fstMi+9m07FTPMMGJfuJvANt+
	 OYECJbc+IoDLOrGzvzqHM7zpH5CsxnDIoz+irkoFa8rvpClOuAq7EGE7obZ4pJrKur
	 gCnj4+fN9BjtRIt3hDIgyuNHG9RlGW3VoPo8N0phybktMfYBirF+qDMVl3Hr+K1i2V
	 0olAoQXbbrXcViwht1G8WweiYZ+QFcB3cKz/5VI8V2aq7Wqg7k3gFKAFahcrYC4M2s
	 M6stpro6wttfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FF1F60DA4;
	Tue, 15 Dec 2026 19:34:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CF0794AB
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B5364400D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:34:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AwAstc-tD0-f for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:33:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE61E400D0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dY4/sRWc
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE61E400D0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:33:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BBD8D43256;
 Tue, 15 Dec 2026 19:33:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8998D1F00936;
 Tue, 15 Dec 2026 19:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363238;
 bh=gS4hYvihVltCkwKL/IWj/teXKphWYNFLIfGy0gapSj0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dY4/sRWcPuzl3ldPJCtXbf7+8S7/eLwzGV2kQ91b6aXRWNcAeDa4tM8TdpVZTkR5n
 F0+8ycaRHHMjn4MXxuHh3tBmmGUgg2Dk71g6NAb0mQxC9TjOmZQGs2RXb+2M3b5p0c
 /0zOBM63NoHscU5RlWTmRzH/BT/6oJA/8Ep8LyxqtEChBnWOuNecZgdUN5eykhQXxf
 WicqjFs34AInGboa3XW9zraVF16mvr/ZyfV9aHLOqgPPvS1pjD4GpRV3HO+ERwO6NG
 00PBukuFPvNvhon24WKtR2NXc/eZdjRflTNNkwihK/DygdYg3DFScWFZSJeMnZcC+Q
 u7UIj2bkxIOaA==
Message-ID: <sashiko-outbox-271341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 08/13] ice: use plain alloc/dealloc for
 ice_ntuple_fltr
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-9-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-9-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:33:58 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ice: ice_deinit_acl() sends AdminQ commands in recovery-mode
  ice_remove()
- [Medium] ice: ice_remove() recovery path frees ntuple filters before
  netdev fence
--

commit 9ef59f6012638a16e52ed09eff2c77993a4119fb
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: use plain alloc/dealloc for ice_ntuple_fltr

This commit converts struct ice_ntuple_fltr allocations from devm to plain
kzalloc/kfree, moves hw->fdir_fltr_lock init/destroy to the PF lifecycle,
and adds software-only filter cleanup on teardown paths where FDir deinit
is skipped.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 14e0c4f9a6b84..cbdb73667be94 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -5540,6 +5556,16 @@ static void ice_remove(struct pci_dev *pdev)
> =20
>  	if (ice_is_recovery_mode(&pf->hw)) {
>  		ice_service_task_stop(pf);
> +		/* A PF that loaded normally may have entered recovery mode
> +		 * since; free its plainly-allocated ACL state and SW ntuple
> +		 * filter list. Only if ice_init_pf() ran and initialized
> +		 * hw->fdir_fltr_lock; a PF that probed directly in recovery
> +		 * mode skipped it and has neither.
> +		 */
> +		if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
> +			ice_deinit_acl(pf);

[Severity: Medium]
Should ice_deinit_acl() be called here in firmware recovery mode?

Unlike ice_fdir_free_sw_fltrs(), ice_deinit_acl() calls ice_acl_rem_flows()
and ice_acl_destroy_tbl(), which issue AdminQ commands (ice_flow_rem_prof(),
ice_aq_query_acl_scen(), ice_aq_dealloc_acl_scen(), and
ice_aq_dealloc_acl_tbl()) without checking ice_is_recovery_mode().

Every normally probed PF allocates hw->acl_tbl with at least one scenario
even when no ACL rules were added.  If firmware enters recovery mode at
runtime and stops servicing the pre-recovery AdminQ ring, each command polls
in ice_sq_done() for ICE_CTL_Q_SQ_CMD_TIMEOUT (1 second), stalling PCI
device removal for several seconds and logging dev_err() messages.  A
software-only ACL teardown helper would avoid touching hardware here.

> +			ice_fdir_free_sw_fltrs(pf);
> +		}
>  		scoped_guard(devl, priv_to_devlink(pf)) {
>  			ice_deinit_devlink(pf);
>  		}

[Severity: Medium]
Can a concurrent ethtool call leak a plain-allocated ice_ntuple_fltr here?

Unlike ice_unload(), the recovery-mode branch of ice_remove() does not
unregister vsi->netdev before calling ice_fdir_free_sw_fltrs().  If a
normally probed PF enters firmware recovery mode or suffers PCIe surprise
removal, ethtool callers under rtnl can re-enable ICE_FLAG_FD_ENA and
insert a new filter after the sweep:

CPU0                              CPU1
ice_remove()
  ice_fdir_free_sw_fltrs()
    lock(&hw->fdir_fltr_lock)
    clear_bit(ICE_FLAG_FD_ENA)
    /* frees hw->fdir_list_head */
    unlock(&hw->fdir_fltr_lock)
  ice_deinit_devlink()
                                  ice_set_features() /* ethtool -K */
                                    ice_vsi_manage_fdir(vsi, true)
                                      set_bit(ICE_FLAG_FD_ENA)
                                  ice_add_ntuple_ethtool()
                                    kzalloc_obj(*input)
                                    lock(&hw->fdir_fltr_lock)
                                    /* inserts into hw->fdir_list_head */
                                    unlock(&hw->fdir_fltr_lock)
  return                          <-- input is permanently leaked

Because ice_add_ntuple_ethtool() now uses kzalloc_obj() instead of
devm_kzalloc_obj(), any filter inserted after ice_fdir_free_sw_fltrs() is
never freed when ice_remove() returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D8
