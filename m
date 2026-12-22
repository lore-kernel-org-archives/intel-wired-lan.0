Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A75606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 03:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lVYCUOc7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m42ZQPXw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C085580A9A;
	Tue, 22 Dec 2026 03:09:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rCV1gYeJ-NgI; Tue, 22 Dec 2026 03:09:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 013C380B7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797908943;
	b=FkmvcRTACvv6zaiNfEKPYMp3wn7GqBlDMWOa89PZAm7fzcioVj6AQ3ULLWcJNZwTBgU/
	 2XnW1GOYEgF6HKxWxfIU8xM5naIzDsNzjVrDLc7sfUD9T/h5MQCqGrR8XnQyXWih9Nmg/
	 mfa/eu75vI5JK4ZEYcwrglovlSYGVW86qfInvHB1K5e6154f94eTJuM4+cFkPlRqvmQbO
	 TnzeyzHm2x7rab9YxMEFpe6eSe7ERlCgQlpjuGD5YILw6RjZZ8l1iP/DV2hQFtWxe/5Pw
	 OD8M7toY2RFyu476xugb94KhFEPvIPCQ4kCddJ8FxqCI03Zut7z6N51ehd303GoBYWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797908943;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=LWkJVUVnpMjOOeDLXzQxUes4aO7rNdMqQfHD4V4lSOg=;
	b=glLiFSAyyNEeXDkywPz5efXk8uX/nR13C13b9OI5vuDqWVMycU80ikkFQjHbdPGTXw0I
	 udPkRNzHqGJ9cS7E1KwdROch81uhJJ/e3dC/Daj0nTOirv3MK7EipGB5PT+t3AwWwL03m
	 V+JyAmInax6C7caXTt6SWxKxdFt5xGl5o2HnHrg9Sc1t3MgcSaxxuY5aKpkeL9mZgUfkx
	 vSSn3/LivQNigqF8N9F5Co6rOG+PbVsT1+OUbbNQTinn8bZoE8QclyUoGGFdwz4GipcGo
	 WFVAieyRbdiLurEqHSxdbLYNqYiRh48ChRs2G2z1SvzsRvqimlJCpBIaM3Un+BBKG9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m42ZQPXw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797908943;
	bh=LWkJVUVnpMjOOeDLXzQxUes4aO7rNdMqQfHD4V4lSOg=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lVYCUOc7znejw0VKXIqEPvU17GtpH75olWv+VYdsOM9xfJ5c5K8kUEXvRk+dW8XWw
	 LaEQ3IZZ2ZsnXFeeTnc69WiiqpIG3vjiTYBLRfdqPPQlBaqQ0PZUprWamf192Yj9bB
	 4kS2tOPFI7gGjSZhlJNUuYaoq9/KGCyL6PTwRMSaiP/K1MXs7pgPT57f82UqarRg9k
	 8wmeD0i2qI3AWfEWtp9QsMdS5k0m0n9bgB2tsUxe7d/oeFEnGN0vGBC5/1YmG7fXQR
	 sdFhB/j9MqSG9lAGS4euyJZgYke6wRfjozFtBAzqM2XolvU9z0FvHpe8mu3TIgU1S9
	 PQtBSPFU81w2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 013C380B7D;
	Tue, 22 Dec 2026 03:09:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 863D6D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:09:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C15280B7D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:09:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sY0c0qfa43Wi for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 03:09:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 64B1F80A9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=m42ZQPXw
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 64B1F80A9A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 03:09:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 503F0612CF;
 Tue, 22 Dec 2026 03:08:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80AC1F000D9;
 Tue, 22 Dec 2026 03:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797908939;
 bh=LWkJVUVnpMjOOeDLXzQxUes4aO7rNdMqQfHD4V4lSOg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m42ZQPXwIcLvemSo3w9al6chygplGNhWvMWo3/DJPo3ZTAwDdxUCjjRXE0YVpL7oq
 M9c8TtAnc7fHHELrXtdXb/t1QrImXw6Oz3EWoYuvGZ1hl0xpI2iTGJ66+5+q00v+Uq
 u72Kjy8rK+rr1oH5gS8VzOB1ENpXZ0XAp/SgMbELu44rqA6GcT2z5C3K4nlLvaenyh
 5QcNwiYpfac7ljhvIv2etWO/gTV1eItbwSYtxBCu0bObIyzCbM9OWZ7btgzuarIYdb
 ZcmzJ2YEzIN6BlWpSBM9YcSII3G85A369/yICzoZTwjYPvoVtcmqDV/k40mEEsdk94
 vv+T/8HsHhMJw==
Message-ID: <sashiko-outbox-283671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 5/5] i40e: update the cached VF spoofchk setting
 only on success
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221030835.2626358-6-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-6-jameswidner2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:08:58 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i40e: deferred vf->spoofchk update races with VF reset in
  i40e_add_vsi()
--

commit 5bbbff7a26ebf4c2b1de1b4cea2a596123ee0549
Author: James Widner <jameswidner2@gmail.com>

i40e: update the cached VF spoofchk setting only on success

This commit moves the update of vf->spoofchk in i40e_ndo_set_vf_spoofchk()
to after i40e_aq_update_vsi_params() succeeds so that a failed AdminQ
update does not change the cached setting.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers=
/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> index a5b8cb9b4d91b..3591e642ed3fe 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> @@ -4921,7 +4921,6 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *net=
dev, int vf_id, bool enable)
>  	if (enable =3D=3D vf->spoofchk)
>  		goto out;
> =20
> -	vf->spoofchk =3D enable;
>  	memset(&ctxt, 0, sizeof(ctxt));
>  	ctxt.seid =3D pf->vsi[vf->lan_vsi_idx]->seid;
>  	ctxt.pf_num =3D pf->hw.pf_id;
> @@ -4934,7 +4933,9 @@ int i40e_ndo_set_vf_spoofchk(struct net_device *net=
dev, int vf_id, bool enable)
>  		dev_err(&pf->pdev->dev, "Error %d updating VSI parameters\n",
>  			ret);
>  		ret =3D -EIO;
> +		goto out;
>  	}
> +	vf->spoofchk =3D enable;
>  out:
>  	clear_bit(__I40E_VIRTCHNL_OP_PENDING, pf->state);
>  	return ret;

[Severity: Medium]
Can moving the vf->spoofchk update after i40e_aq_update_vsi_params() race
with a concurrent VF reset and leave hardware and vf->spoofchk out of sync?

i40e_reset_vf() runs from i40e_service_task() (for example on a
VF-triggered VFLR) without rtnl_lock() or __I40E_VIRTCHNL_OP_PENDING, and
recreates the VF's VSI in i40e_add_vsi() using pf->vf[vsi->vf_id].spoofchk:

CPU0                              CPU1
i40e_ndo_set_vf_spoofchk(..., 1)
  i40e_aq_update_vsi_params()
    /* updates old VSI,
       unlocks hw->aq.asq_mutex */
                                  i40e_service_task()
                                    ... -> i40e_reset_vf()
                                      i40e_cleanup_reset_vf()
                                        i40e_free_vf_res()
                                        ... -> i40e_add_vsi()
                                          reads vf->spoofchk =3D=3D false
                                          /* new VSI: spoofchk off */
  vf->spoofchk =3D true;  <-- diverges from hardware
  return 0;

When this happens, i40e_ndo_set_vf_spoofchk() returns 0 and ip link show
reports spoofchk on, so later enable requests return early as no-ops while
the new VSI has MAC and VLAN anti-spoofing disabled until another VF reset.

Before this patch, writing vf->spoofchk before i40e_aq_update_vsi_params()
relied on hw->aq.asq_mutex release-acquire ordering so i40e_add_vsi()
observed the new value whenever the update finished before the old VSI was
freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030835.2626=
358-1-jameswidner2@gmail.com?part=3D5
