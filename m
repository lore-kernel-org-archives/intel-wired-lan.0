Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993D4606A6A5
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ebK5q8sT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe4kxNuJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D130810D3;
	Tue, 15 Dec 2026 15:18:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4Lqr5jz4pCx; Tue, 15 Dec 2026 15:18:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2775D810D4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347930;
	b=ZxCtL8UISeL/iOBzAh6G6meQZtyrVS6T+bhzuw3Es+bRoqgUX4NteW/WNQ8Er6SfTKfy
	 K04Gbo9KckmEsMwx/u9AF5YB4Pox9tVxBaURANk4qn07IHNcR0ouw6YQQ9kIwcxgJLCJX
	 pbgAoM7McyATwnWXoYARH47vV3fxvB3DGq5CQ5TqiQjYLyMPV10XFZiO+gDlEHZC4Q+XL
	 nLIqkjLCBbL4Fzf/bmtntOznGkld54yIEMbArIPvfuM6gTWPG5Ns/sKbYG4aJxB8dAlku
	 eDYI2TPxl3vhRSHnOczwg8RMyUjiGGOOEH4p92Zjgm+Im29NtWMQmJXV533ceOomNDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347930;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=LCBcAeO0AoP0asTYKxZ8GJHj7vRJvKXqV6yVlXBzB+Y=;
	b=CD0w1zipYt5ff2M+IDFiu7cIerp+rISS+giaApIUUzq0kDQIP13PJHfqxwhXwZ3CVn1E
	 wY7jfwC2hsTWTgx5SKst4sI4t8Kc9L0cu3ln1ve0WmrVxoRQgvvjjmRriwbZPLOOpz/fP
	 aANSDZQjIu9CAD77sPZpQTG8FhRCchV6pl+4nuIX1skHKAbMHp8j+EGOgNPmL2X6df3dM
	 9jWggCdBvzXT/n2nDyaNj3OOD2tfOVEzH4Z+HczelwP3iqmUB60ft/zmqwUb+7tXnOgRt
	 DFuALFtlyWA1Lf5CSVzyCs5512sTI2BxEKrEW73i/qXnx37xaVn8Scfpa3L2IgeUcng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347930;
	bh=LCBcAeO0AoP0asTYKxZ8GJHj7vRJvKXqV6yVlXBzB+Y=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ebK5q8sT1K1KGM0OIUb+Mozw/sXMzlGz5vDOqsHnsKNAfThr4JaOHq/lqGXCdIQNy
	 voowCArya23x+uIMvc08J7xpvePBY6mgAIxpdbsrsnQZizSqIN58kgX98ezjqG9j5o
	 EXPE8bpiTkQOnLsHUeJCpbjqKPE49yYdGISNrkzW91MQP/uyCCPMmIyW28l/39pFA8
	 utcGNxcBlDlpePukAv4ZSIV8+z0zeTH2J46xp8tde1EJiPZghmrRqYhVZXHAU61wo1
	 ZWC5/26M15Zfvc/7XDvvB9W2gogYvhDuReEnbwFIBtAig+90xZ7Nro2fkMC++9DKGW
	 UUc+iTumHHm2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2775D810D4;
	Tue, 15 Dec 2026 15:18:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AFD6913C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:18:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD04F40B50
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Be6wwIIQBSBL for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:18:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1526B40564
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fe4kxNuJ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1526B40564
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:18:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 07253458BD;
 Tue, 15 Dec 2026 15:18:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDB51F0156D;
 Tue, 15 Dec 2026 15:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347925;
 bh=LCBcAeO0AoP0asTYKxZ8GJHj7vRJvKXqV6yVlXBzB+Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fe4kxNuJSQnuFs7hvU/mlGDESe8RMmsRxlyGY5UHRJ7A5GWBM/NX9v5jYrVyuZDGE
 TVC4NlofnN1X8HxOGuOsOZykDnGzudUZlpkC5ekMaUjEkrQ3owwVfo0h56RZqLTvIm
 CxUQ+Tu0e10l0kkHXEdQpl5qDt2ijqPRkLOU80u+hicrO0uXxBFHPsU0sAQIGO3l7n
 //GHbzb4Hr+gLW+7LdfxxoSUDmWoJupZs6MurgIy3GJL33CLTG6JNhxo8h7huSiInF
 /ap/pPP/VNq2QezvttMmkAR2suHYofSjYylUxZGpn+TohPpF7/RS0OzTrQZ3uDX7Hz
 GYkbPRRO96u3Q==
Message-ID: <sashiko-outbox-270933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 2/4] idpf: enforce strict ordering on BE
 when reading XDPCQEs
To: "Alexander Lobakin" <aleksander.lobakin@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215150523.1754126-3-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
 <20261215150523.1754126-3-aleksander.lobakin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:18:45 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: missing READ_ONCE() on DMA loads in
  idpf_xdp_parse_cqe()
--

commit ffbadf67d15e5a9c30f4c9ab6c5f7e9765bf6dc4
Author: Alexander Lobakin <aleksander.lobakin@intel.com>

idpf: enforce strict ordering on BE when reading XDPCQEs

This commit changes idpf_xdp_parse_cqe() on Big Endian builds to read
qid_comptype_gen first, validate the generation and completion type, and
issue dma_rmb() before reading q_head.

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet=
/intel/idpf/xdp.c
> index 1d8ed7ac3e178..48320ea004dfb 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
> @@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_split=
q_4b_tx_compl_desc *desc,
>  #ifdef __LIBETH_WORD_ACCESS
>  	val =3D *(const u32 *)desc;
>  #else
> -	val =3D ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
> -	      le16_to_cpu(desc->qid_comptype_gen);
> +	val =3D le16_to_cpu(desc->qid_comptype_gen);
>  #endif
>  	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) !=3D gen)
>  		return -ENODATA;
> @@ -247,7 +246,13 @@ static int idpf_xdp_parse_cqe(const struct idpf_spli=
tq_4b_tx_compl_desc *desc,
>  				IDPF_TXD_COMPLT_RS)))
>  		return -EINVAL;
> =20
> +#ifdef __LIBETH_WORD_ACCESS
>  	return upper_16_bits(val);
> +#else
> +	dma_rmb();
> +
> +	return le16_to_cpu(desc->q_head_compl_tag.q_head);
> +#endif
>  }

[Severity: Medium]
Can the compiler still split or reorder these descriptor loads without
READ_ONCE()?

On the __LIBETH_WORD_ACCESS path (enabled on weakly-ordered little-endian
targets such as arm64 and riscv), *(const u32 *)desc is a plain load.
Because upper_16_bits(val) is only read after the early returns, the compil=
er
can split or sink the upper 16-bit load with no dma_rmb().

On the Big Endian branch, desc->qid_comptype_gen and
desc->q_head_compl_tag.q_head also omit READ_ONCE(), allowing the compiler
to tear or reload qid_comptype_gen between the generation and
completion-type checks.

A stale q_head causes idpf_xdpsq_poll() to miscompute done_frames, making
idpf_xdpsq_complete() prematurely unmap and free in-flight DMA buffers and
underflow xdpsq->pending.

If 32-bit descriptor writeback is atomic as assumed for little-endian,
le32_to_cpu(READ_ONCE(*(const __le32 *)desc)) avoids both the #ifdef split
and load tearing; otherwise READ_ONCE() is needed on all descriptor loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215150523.1754=
126-1-aleksander.lobakin@intel.com?part=3D2
