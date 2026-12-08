Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFEB606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 10:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A4F4aE0h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aobk7sDE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2981440598;
	Tue,  8 Dec 2026 10:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ErtULHCXMwJj; Tue,  8 Dec 2026 10:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4F2A5405C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725329;
	b=p0RTDKpowePTUUwbignwrnA//8BKAKvGbZxFoCkud1oJCA0mQcPGJrfYI1HfvcG/cUu2
	 WO4A70vRwQokNdXpQhHGO4tpYKGT/gZo9dNray4h7Q1UWhFzerP0e+Sg7d+qkuG+/Voct
	 AjQuCOi+vP813+Wji4XxnmP53qjcyyQspXQBSUQnvONPFmTARCIEs+kB6voSVumsD1Mzv
	 sgM6cvvFk+DXwn/hXIgolNlPUChYOqR1wkC2V+OgFnKQAWnzQszqmTj1ixf2TPDX+3hhE
	 0w2rym2x/V2INCdlAjZqJS7AcLBEMdMpN8n7siiWZlwPks9QWlA3Qke0z8vSgXWyjxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=4XuBNg0y4+z+9vFXVkIWQbtbK9YsAgGtKUlMcg1wr0Q=;
	b=dATZMUxtVg2SN3nPm1sFVAfxb3koFdE3/b04yNtR8sbt1NpPOtC8ZTb777MM74CI9XGo
	 K5JqkKCKbT9RZ3aety5SMmfQEGo6AZAXxbfhAzDRLpA16bw2wF6fx/IfYikZnQy8nkcSK
	 gr/zcBQFsdzpzwlSebyT2zdxCPZXc7RtHpS8WcAFDNFzkcKYJtJnvnFkbKhBPtF7KlwHK
	 WxKb93+mJKoNLj710LRRnDy/winQOTFoO3LcZ/gXajguQyD8XMG42Vvp9jMtnP3bPqBt3
	 t0xAHW3V+QnLQVxOBjBCxrLp7nYF0Z1xwyBSqv0iXBwmtNdbauKEDoPeDlViQLCHISg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796725329;
	bh=4XuBNg0y4+z+9vFXVkIWQbtbK9YsAgGtKUlMcg1wr0Q=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=A4F4aE0hvHU9vt9VTmjoao5a75MSnfufN7z4jcZ6Hs9kKsGMruKukx4EpeURprGPd
	 puMs8xrI4pRtWjTmXJuiDNdnldAASqhleoeHVHqohL+w/OwGekWZgzgQGDf8fKZZZH
	 4/TCZu9nMI/jTPariGw4prbaO/Jr3z5NltKWPIvZc/9kl3/8SZ06tKbUDaQbcpopCE
	 lK7aDa11KmbAWoFh33pjwkwxCgksMtpWl+D2nz/FuNmanR+fmROdOrqGYAE2mtg/1t
	 bfPAf3NSliIdK4kMZONqI7YLOkXK82YDvzaDL4fFrpf9Xs2wi32gXDuycDWMJ0Biem
	 A1vLNjRxYhnsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F2A5405C2;
	Tue,  8 Dec 2026 10:22:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 344222BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1AAF8605E6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VHUSbTv9CN75 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 10:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2F36B605D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Aobk7sDE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F36B605D6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 815426135B;
 Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAC41F00936;
 Tue,  8 Dec 2026 10:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725323;
 bh=4XuBNg0y4+z+9vFXVkIWQbtbK9YsAgGtKUlMcg1wr0Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Aobk7sDE9rgOq+E6i9PB8Loh0XIPcY3I7JjrHJgS4OtkDB38D1CSzO37uswflw0lT
 NsPT2gurvodZazk8V3AjwS5NbWMYupg/ylhOJrlvsONZvvHHxEYrJ52Txk3YlTi1dI
 RKjQF1yYriyHnhCy4Hw81C431hYU1EDP8m0Gt7EY9aAWqEB08nzrcL+nB+v5Psvlbx
 ubzk56tLlymCKh7OMNvLcMWJVCn7163xF2BfjQzCKS60NgJomITaq9WD3HiHgO2PaA
 D7FUzBVAhEoh2by+Fe7a2ORWXtplJnjd9IINe3OwbL0QiGZQyzp7v1/3CbbUO3xn/a
 XX1IJDoOmbSyg==
Message-ID: <sashiko-outbox-256172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from
 the response descriptor
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-8-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-8-poros@redhat.com>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_aq_alloc_free_res() drops ENOSPC on shared MAC VSI
  list alloc
--

commit b351d5dc1f19a6fcbee13290c0d3a4cf0d6b2758
Author: Petr Oros <poros@redhat.com>

ice: take the switch rule AQ error from the response descriptor

This commit reads the admin queue error from desc.retval in
ice_aq_sw_rules() instead of hw->adminq.sq_last_status, translates
LIBIE_AQ_RC_ENOSPC on rule addition to -ENOSPC, and updates
ice_vsi_sync_fltr() to check err =3D=3D -ENOSPC.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index d06bd5f28509f..bbc20f362c440 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -383,7 +381,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  		 * should go into promiscuous mode. There should be some
>  		 * space reserved for promiscuous filters.
>  		 */
> -		if (hw->adminq.sq_last_status =3D=3D LIBIE_AQ_RC_ENOSPC &&
> +		if (err =3D=3D -ENOSPC &&
>  		    !test_and_set_bit(ICE_FLTR_OVERFLOW_PROMISC,
>  				      vsi->state)) {
>  			promisc_forced_on =3D true;

[Severity: Medium]
Can this miss MAC filter overflow handling when a shared MAC filter
exhausts firmware VSI list replication resources?

When adding a MAC address already present on another VSI,
ice_fltr_add_mac_list() calls ice_create_vsi_list_rule() ->
ice_aq_alloc_free_vsi_list() -> ice_aq_alloc_free_res() to allocate a
VSI list.

Unlike ice_aq_sw_rules(), ice_aq_alloc_free_res() returns the raw status
from ice_aq_send_cmd() without translating LIBIE_AQ_RC_ENOSPC in
desc.retval to -ENOSPC, so it returns -EIO.

Because err is -EIO, ice_vsi_sync_fltr() skips forcing promiscuous mode,
re-arms the filter changed bits, and causes ice_sync_fltr_subtask() to
retry endlessly while repeatedly logging "Failed to add MAC filters".

Translating LIBIE_AQ_RC_ENOSPC to -ENOSPC on allocation failure in
ice_aq_alloc_free_res() would preserve the overflow path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D7
