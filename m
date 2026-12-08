Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE750606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 10:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hHE5ul5b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avl6gvqI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE2BA80D7D;
	Tue,  8 Dec 2026 10:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VrngseFEwD0o; Tue,  8 Dec 2026 10:22:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A9B780D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725330;
	b=IaUiezHVEuO/ZsNZPP0Xy8l9C1Z51sEzRl4LfnhHC2DJ4T43YoHJPge1GC1riGyk2nG/
	 vwFbK5ni/4n2Y55daT57m7zSz9IBIvJ8s5U5LZqLuKX452J/T3TWLgyKDiCTvCnL1K//t
	 5Fu1HVsic+RVeLjsqUIdERzG4rh8/GOtdXikERL3yB0ibCQ6mfNWNgHbyTPxOx/i23Llr
	 zjD3Sbed9fEf579l/0hevbGXX3/zq6COYy49iqziJtca76WMqBLR5vGh9tnnCwugMi6Z2
	 MNZ8ge1Xcl7rd8gyjM4i2KBIisZF090ZEIlVq92v1x390QU6E/v06EnlMoXVHf4IXpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=okUnuI/n5hG9zCVCVuHtVn7d1ZBIH7ulO6ywVE2928g=;
	b=rLIX8Zm85HAKd8TFb40g3n6lX13wzMdsVP23pbBzyiXZZaA7GR/5f3k1JD83JaBbTOV3
	 zW0SaCXzgRNc1SjXG3t/pAxF0+uy1/p03cTa+zDf6iC47sCphErJt2nq9KOIIZWxuhC3u
	 uuw3AC8KTQsiuqoCguTxSev/o72ICmV8153aeGAgGaOnZY80K4XYnKIhgKef+gu/B+if0
	 nez3go/7kuM21h/1V6l1vNODqR9vQJGOqLlgUg+rXPd6rLlQVGtEF6kBjQhLfIyzuYb3/
	 vU5dt7dcdUBZNLvapO4Il9tqO3t2g4POO3TjKnMeskHxxgew3HoLN7DgCt9DVbXXbqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796725330;
	bh=okUnuI/n5hG9zCVCVuHtVn7d1ZBIH7ulO6ywVE2928g=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=hHE5ul5by6D7wDP+zOEeYBWkoF23JGFJ2t91Uh4+1dLfbikKfm1/k9NmOvMb/B/Dh
	 zFb1t4KWbNlsF8zNBoWERRP+25PvURdMTe5HvyngMV+JdGHNTV+owZlpo5jot1jphW
	 Ux6b+YfXbLgtCbjbqdr2lSor2QJt1+GGtSIX1Yl1Q+eIllaROZVU5M5csED+b99/MU
	 DYwFjxdCiwbFZDmXmkVOMtyr4bZL3sE7YvJtzDbkFp/dLOkPqMLqYA8yw+5jUKohIt
	 jkLEp7bQnvTX9m2NG06UA0ci1qI/XdgeEJOM1F6Bn2M8fG5KDwPPDjYBG24xLh9XDe
	 NqLDFjYhSv4rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A9B780D36;
	Tue,  8 Dec 2026 10:22:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 41BE718CC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 32E7440598
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BwChvG1ARMVq for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 10:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FADF405AA
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=avl6gvqI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2FADF405AA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E00CA60E3D;
 Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7727D1F00A04;
 Tue,  8 Dec 2026 10:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725322;
 bh=okUnuI/n5hG9zCVCVuHtVn7d1ZBIH7ulO6ywVE2928g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=avl6gvqIxUcx5j18Z0hytxOTOOZqv397b+sHSghBlpTv72eD2f0NHkngvt9RvIOg7
 O0f1/3XGjKXcgy8h50n2dy5BUy9jQ3qsOEwE73bejw0j6tKx4rWBJ362j5Ds4EVtZw
 GZ3GRd7pA43FJbqbxgCUoBa4HgMHU7PfUyDclGnj9S1CFXxMvpxOR5WbNQAzbPH+Ma
 m99pff02Y1KHs52UClWWKTS54knImazvgLWBMNmnWdF1z0Goq/Ot47akuh7M3m9s8v
 YiH4Nns7yeQNoKNrk1DFGZHXm09WxJsODkbJQcmQh5PK36FoODGmYEUS8iYpdxYCRp
 Ky0NOh2EDenCw==
Message-ID: <sashiko-outbox-256169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a
 netdev TC change
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-5-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-5-poros@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:22:02 +0000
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
- [Medium] ice: unprotected vsi->tx_rings access in
  ice_vsi_cfg_netdev_tc()
--

commit 776f7a3c0e45fc0204f8b10abb01e71d025a43f2
Author: Petr Oros <poros@redhat.com>

ice: restore the default XPS map after a netdev TC change

This commit clears ICE_TX_XPS_INIT_DONE on each Tx ring in
ice_vsi_cfg_netdev_tc() and moves the ice_vsi_cfg_netdev_tc() call in
ice_vsi_open() before ice_vsi_cfg_lan() so the default XPS map is not wiped
right after being configured.

> diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ether=
net/intel/ice/ice_lib.c
> index 910951a179502..c54b87e2ce470 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lib.c
> @@ -3267,6 +3267,12 @@ void ice_vsi_cfg_netdev_tc(struct ice_vsi *vsi, u8=
 ena_tc)
>  	if (vsi->type =3D=3D ICE_VSI_CHNL)
>  		return;
> =20
> +	if (vsi->tx_rings)
> +		ice_for_each_txq(vsi, i)
> +			if (vsi->tx_rings[i])
> +				clear_bit(ICE_TX_XPS_INIT_DONE,
> +					  vsi->tx_rings[i]->xps_state);

[Severity: Medium]
Can this race with ice_vsi_rebuild() freeing vsi->tx_rings?

During a PF reset, ice_rebuild() calls ice_rebuild_channels() after
ice_vsi_rebuild_by_type() has dropped vsi->xdp_state_lock and rtnl_lock.
ice_rebuild_channels() then reaches ice_vsi_cfg_netdev_tc() without holding
vsi->xdp_state_lock, rtnl_lock, pf->tc_mutex, or rcu_read_lock().

With ADQ active, a concurrent mqprio qdisc delete or replace can enter
ice_setup_tc_mqprio_qdisc() -> ice_vsi_rebuild(), which does not check
ice_is_reset_in_progress() and frees vsi->tx_rings synchronously:

CPU0                                CPU1
ice_rebuild()                       ice_setup_tc_mqprio_qdisc()
  ice_rebuild_channels()              ice_vsi_rebuild()
    ice_vsi_cfg_tc()                    mutex_lock(&vsi->xdp_state_lock)
      ice_vsi_cfg_netdev_tc()           ice_vsi_decfg()
        if (vsi->tx_rings)                ice_vsi_clear_rings()
                                          ice_vsi_free_arrays()
                                            devm_kfree(dev, vsi->tx_rings)
                                            vsi->tx_rings =3D NULL
        vsi->tx_rings[i]  <-- use-after-free

This can cause a use-after-free read or NULL pointer dereference of
vsi->tx_rings, or a use-after-free clear_bit() write to a ring freed by
kfree_rcu() in ice_vsi_clear_rings().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D4
