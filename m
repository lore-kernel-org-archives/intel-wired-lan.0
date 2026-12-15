Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924A9606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JABZK3Gu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQgdYBaA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6AC6881F24;
	Tue, 15 Dec 2026 19:49:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JsgRzhM89ZpJ; Tue, 15 Dec 2026 19:49:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1BC481F51
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797364139;
	b=UXW77u2p21aP730gs9row2ObkHJHeVcjqE/ewh6C1vHxMglx7sFo2IJ+tb++lrlNTKv6
	 6X02YnAyBN5sPLYf1T79mPgHUsTYlfH4Qv8TBPR3+xFg1q5PMM3JmTBjdjl8D7CVklzjF
	 IPVTnDTgmh3bx7mADeWLLQO1tHbiq7g8koQNyBTHD0VE3hAh+X4qlbmmYNdq6sOsTdaqp
	 tGSAp8PZf9ddggiroFP0rZSKuDA/qNzJ8Vf3OOFKBUWdQZHqGi865omF9tO4TsPAqSH1u
	 N7E8teh2C+SRHjGCgMoJHUiWe0UhduQu6t689s6qwIiptFqgMY9S4Lp0jz9rzYw8DxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
	b=j2InwmA9m4M6ccbf4iO4HOe9B1qYVy9P1GHjLMhPGI874WYvJXJHiTpF7QXixqGWdXy9
	 cQOYtD26UdNLBs11pHUK6W1VlSvka61hTxguRHPvoGsjPyn0EjbQIVCL/UwZwd7VHheau
	 1IriUUPn6tJJvTN5l223IgOT2OZuX44Y1mqr9htSj4wNx0D/x52rpxC4my3aY8xnEj2AL
	 M/FfW9fkjuBIqpp42EzJpzQjtYjR56PfRIvUMWKzx+7hFrFejQvnXrra3SG7yYdQJ9oAe
	 XVriQhXjjghMaEsHR1kvlkSRZuoZMU5hD3IlrwjEuh6lnseF+QY+1gIH66F8kuTmzjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797364139;
	bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
	h=References:In-Reply-To:From:Date:Subject:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JABZK3GuuP8hE40u3Lk53fQQ4ufT9f0EzkujV8osTtPpHA6mGHo/+V7GBgBLslApM
	 ijnFIrpd4R40AJKudD24dT3tKcNr+DlkBPIwRbLLZvSvhez3VreGYr415ahN9PvOjl
	 zq+Lx1flolwhtXnj2GRcj1WymSebKRTyqBePjjFgyCkIJzyNnaEKHfY3uz/LV4d5QP
	 YKi41WfkunZd3YlH6R33cOeDxXpI3CJBBO0l3U3IulVDxiiVziKgG2P6jn8vImnGkb
	 iQH4pB6Jthn1Wd3c7vTD5DdG6QIsVV/Aku+i4mhzxBAnKKxV2dNS5Bf0vVLTIpXTyl
	 dueJec2I95/EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1BC481F51;
	Tue, 15 Dec 2026 19:48:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BF04372
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:43:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CDF4400D8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIZEjxNcqbPJ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F0997400D0
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::233; helo=mail-lj1-x233.google.com;
 envelope-from=rkolchmeyer@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=MQgdYBaA
Received: from mail-lj1-x233.google.com (mail-lj1-x233.google.com
 [IPv6:2a00:1450:4864:20::233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F0997400D0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:43:25 +0000 (UTC)
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-3b02426c82cso12159901fa.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363803; x=1797968603; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
 b=MQgdYBaALZ3W6Gk+Qe9zQwUUVYC4g7h1Y+3AWefctHcH/k2NV7DoVbKQvcn8f8uXYt
 e6fPGN/V4dIo8+lBXFUz9YvFdMLHQ4SfJtxU0tI5ck2WZBsr48j9egPWtXhX64GzZcyr
 yewtWSpB8armWZkIdBt0d7Nj9PHS79EB/HDus0Pxpqwo4IJQblP1TGsthHK1Wh4PZu6r
 fbb4G7V8VogxI1BdcGO8gbdSVsp2qDrGHn3a3wo6Vx+12d0kt+4ZdCLnUAsKaT0ITetF
 xDaFOGN36YGOagjJIifQs1P7/YGvXLMyeDsDZW0H9nQ0bkVHixWre5QIv+8iz2Iim1tF
 orIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363803; x=1797968603;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
 b=drNQMdifGFLAgQqwPd5GogN3LWyVSAKehQnYktijy0qbEmuVgZdfoaXru7peWwQqjf
 9XOW0HM54EQ4gTlq/+j2JKPoruv+Ciw3Z4U0ZuFTSE2v0UV2sU/uRvVqDGp4VCYjf7pE
 lO6YeJplsnWMo/J4Qv5WCE4RLw/VJ0hsgGjYdHscfTIMop4FA+4wDYsJR6BB2xhbxEpG
 oAuLm1Ulya3IihLw617LI6ws/NQ6DZCMQsVEGAYm29G9pBbe4PqwjsseExX7GfK//Z22
 +Z5YPtCr59VAC2wvV0XBR41nIcX7i9YmUDRl02npTb/AepyYQZrqxV640G2sX2C8Q8UG
 5Jiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFONjqSWfM6vwuMFJOwjKI/7CcSt5gpf3F46FrAGuZ/PwGITJrYNtDl2bHd0iHAEbq/pmIGyF27B4EFhSrQQ+A=@lists.osuosl.org
X-Gm-Message-State: AB4q+uF35O3WZDOgr7J+S8nnm33k60aHm2roA6lQMWZQsd9UP76rqCob
 If07XIlHI5CILOxCuyb0mhTcvrnnEmPQTbGzp1hF2UuuLYhGISXU2umW+XmA2HA26HwfmcTmPQ+
 JQkt5mkk8XaQX6WOiDsmvezkYG/BHj+DbCaISHY8=
X-Gm-Gg: AZFdTZeoavblyNpqySrwayyTsbyucBOc/uZCcqUsvkOi+TQgY/4A5+Gupvfj4xNpKvY
 VhwMoxqYmS074V1RVwEsF//j83Q0iYrK8Exosy6ACHRT7YYru5QJMD6VLl4urlNbxLKAvP89egz
 /ckLo8NS3nHg5/Vl7R9SD3/G5zBvpM3BIq2rXTEZ44u5ObEBWj6VRib270Ov/eOWvQ9rpKsmIts
 gksP8bWBNjMrdYtQ5ySHKvgXmSVB5ZXqm5gDm8+6Ur0UdMB+jT8aTMfAH7K7mt+UTS7fCkkd6gM
 adYQKrNZJt0+A+fsffy1PagWmyN/SBGEL1B2ehdNLQUb2h1iSdPokde6cpej524GjVLEluVexET
 yW8WXnE9ZLklUBlRNY43C6z4o3m8FptVQVuJR7uNcNyvFdPPwY+CCjUZ4SGbMMXQ0iE2HyfuoXb
 YnDjXAZU7KfDY0gD7Yyr/8AVRRIpjsQgrwLBjEEQgHGQg=
X-Received: by 2002:a05:6512:4205:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c54bfdae5cmr70826e87.42.1797363802949; Tue, 15 Dec 2026
 11:43:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215193751.1607768-1-rkolchmeyer@google.com>
In-Reply-To: <20261215193751.1607768-1-rkolchmeyer@google.com>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 15 Dec 2026 11:43:10 -0800
X-Gm-Features: Aa3M54o3jymCmsHZnlceaR3XMnMx1yyjYvzKprvVWOugI_V1fcSWIl3NdLLUJ_U
Message-ID: <CAJc0_fxND-sPpi-9APAQSTk=RX888-K0DCsYZ=OOWAkzBUozcw@mail.gmail.com>
Subject: Re: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on
 vport dealloc
To: rkolchmeyer@google.com, stable@vger.kernel.org, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 emil.s.tantilov@intel.com, aleksander.lobakin@intel.com, 
 Kevin Berry <kpberry@google.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 19:48:59 +0000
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
X-Spam-Status: No, score=-23.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:37=E2=80=AFAM Robert Kolchmeyer
<rkolchmeyer@google.com> wrote:
>
> Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
> kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
> during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
> idpf_decfg_netdev() before unregister_netdev().
>
> Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
> race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():
>
>   CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
>   ----------------------------------       ---------------------------
>   idpf_initiate_soft_reset():
>     memcpy(new_vport, vport, ...)
>       // snapshots vport->rx_ptype_lkup
>     idpf_send_add_queues_msg() // sleeps
>                                            idpf_vport_dealloc():
>                                              idpf_decfg_netdev():
>                                                kfree(vport->rx_ptype_lkup=
)
>                                                vport->rx_ptype_lkup =3D N=
ULL
>                                                unregister_netdev() // blo=
cks on rtnl_lock
>     memcpy(vport, new_vport, ...)
>       // restores stale freed rx_ptype_lkup
>     rtnl_unlock()
>                                              unregister_netdev() returns
>                                              idpf_vport_rel():
>                                                kfree(vport->rx_ptype_lkup=
) // double-free!
>
> This causes either an immediate SLUB freelist double-free BUG_ON in
> idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading to
> delayed GPFs in unrelated callers.
>
> Remove the premature kfree(vport->rx_ptype_lkup) from
> idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
> idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() after
> unregister_netdev() has serialized and drained all netdev operations.
>
> Mainline is not affected because commit 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
> struct idpf_vport to the adapter level and removed both kfree() sites.
>
> Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
> Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> ---
> Note for stable maintainers:
> Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
> this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport"), which is not appropriate for
> stable backporting.
>
>  drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ---
>  1 file changed, 3 deletions(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index fd41d4bba8e7..ba9fa3c17752 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1050,9 +1050,6 @@ static void idpf_decfg_netdev(struct idpf_vport *vp=
ort)
>         struct idpf_adapter *adapter =3D vport->adapter;
>         u16 idx =3D vport->idx;
>
> -       kfree(vport->rx_ptype_lkup);
> -       vport->rx_ptype_lkup =3D NULL;
> -
>         if (test_and_clear_bit(IDPF_VPORT_REG_NETDEV,
>                                adapter->vport_config[idx]->flags)) {
>                 unregister_netdev(vport->netdev);
> --

+cc Intel/netdev maintainers and lists - apologies that this got
dropped from the initial mail.
