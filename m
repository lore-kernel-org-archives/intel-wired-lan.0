Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A2D606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 10:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eW+QzPWZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9Cv89a8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CACD4606A3;
	Wed, 30 Dec 2026 10:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0cY7EP29sVA9; Wed, 30 Dec 2026 10:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7D0D6606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798624985;
	b=pYecGMk7yhqJhgXh4JCLLcX5wiknbdbUlEr+VbGofUB8ZoHCI53b44ep6EACkLZkyG+C
	 98Sc4eQBb0ZxB0VRasHD4xuQBU0tDjxElBIwxFh+KDN5c66inkpRzhKZH6erFjEjeUPIG
	 TLHQEOj8jJK4QzIUPPfoyQ+AInneO5fl+k4coxvsXrYUmIOo9mkJTlL3zbT0QmedfxKSH
	 8sghR2lGTQdKdu6olIbG1JknTrVpqCyTtjQdOk7gWT8dxsUA445Ft092YQVw1ore+kfA6
	 AD7HcU9i/5bWLsyAK+BJ3KJ9NHH6VoQR39vdsLCE8/G0qgfHjjzxJ1tP5CnQVmpgTAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
	b=OgmMoWYz8GALRjfOjJpwxV9hewzqWikNPeGSxYWVshFuotWVwbJc5fL+LdUj+xIGZRsh
	 idYA2DezpC7roJhNDg6o9xPU2wWXNJ7Ukue9XBODFCj1Ucd28unNwaCmwN1B6XZO+yk9i
	 GeNOJjxc6k0XW01InSxWhpQp1aAf18A3RcEkXxN94ctGiqt13sNvjmdcZPEUBSvpOF2O8
	 PLOoOkz/xtvJGsgio6XuJ+8mhSR5to9IiC9FMcqNOL90fy0FRDo2q1yEnfZQOSd22Gz07
	 It9ym4brMggOhB+XIV38ks/w+uPFfgJiLsEGlWn75/pQOSUWiu0AXhzQLCju/4dRMlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798624985;
	bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eW+QzPWZGEgizc+AT8nD/U37EuwWxXE4mm4gtW5xN0rDiG6pNct0xDGj/mny8gkeq
	 otgoMlXzrjvZ8XV4FEZoBJCDrbHPNg6miscyVw4qu/LJid9Cme8V3xfTJn0gpvxGYv
	 aSvm0Vqv1/DAW/pvmwaUkoQCaeJSWWTtzKl/DYRuRtuesO1+fiINxpo0/GXmpyNhjK
	 Tn7lg7jylM+2JfplErNRMHRxpL5H909A032t17iunoeaguYCqFtwDeucA299VnkvRJ
	 wBgcJt7yosCt/ITU/1yWmXPhlk/IrroIGJ75ZOp3GWNySZXFf7IPm8AM2LSe+ehnS/
	 rl8GHMNxxk9lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D0D6606A0;
	Wed, 30 Dec 2026 10:03:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F77CD32
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:03:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 90FCA80839
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ik07wWJbCRdm for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 10:03:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8384080742
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=david.laight.linux@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=s9Cv89a8
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8384080742
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 10:03:02 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso20281985e9.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798624981; x=1799229781; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
 b=s9Cv89a8A9Ra0BAAXWL9Y19LgQrInQjYC9BxxD78QATU3gpaK5UVyKPuKaEHm2qM0K
 3q/dwanP0UxB7Rx9LFFTA3pgD4AspDRor5FZ0UXXsR1gf4ew6KQD4ojQv0J7LOt6+VSC
 JQFgrDN3RmnDwV1wIWv0WhhFzvd5qiimOHG973M+Lk3ZzsjW/N2cp3SYpx79FMy6pxVF
 HLnS8ChKK2Edh4okqHST+x1gpjP1+4yuJts82bDk4fUDROjb/NK3AqoanpqLJH0sSYw5
 JACLwfS/e7pTs/IZVHBxrDcDuvK8fhdNGNWx2vJvvsoIoDe1kp7wQ2Wncnqf+4TLquzb
 g0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798624981; x=1799229781;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
 b=STGkirqVyzU2eQw0DCajWwOW/CbhCfqwe84QXbAMuBagVBY9YdwB5T+/NQ+KegYUal
 dFYpNYh5y7lqmn5kBmM+qeQPbv2+7tukVoiuNnRedvmIA8jSgH2BxxXq5KQuqpSHq9+n
 AQog/VFL9/ZbBkaEr11Rpteen5G6XL6j3AuOrcxVOI0iRwu04mW2da4uexzbQhhaPZRt
 dXhapsf/vQC9C3mCKAr+VvvKHiAVyCquRY0Bsu8eOZj0LPdgMducMkTtYHZkMMhq/MIx
 7pmA5F+iu6I67EWmdIPnyNOFX7jluVL5NWDufRJyUrbh8cB4sj9GEBB6fBRPsjGo/RSN
 t5mg==
X-Forwarded-Encrypted: i=1;
 AL+hErEmR+VLgrXAfrobrdPF2xFIW+6MdQz0nlI/DU7GKYyZlOgHHXPgWOm1nRul0U8kl24mbVtddWBzLiEOfvXYd54=@lists.osuosl.org
X-Gm-Message-State: AB4q+uF1O4VIbrYAbrUZfBzArJePV1AcWewXSlxWyNbOgv1vidlTGC1I
 KqD54t9H8ym/Yf1pti1EJgr5BK8QdHyxVrvJR4BH/NInoDL1CKrFe3mu
X-Gm-Gg: AZFdTZdQ+pM7oX+6CWpJ/2rbnW6Z3sFwxtMYHo+ZY1YlWnRr37Ct5JX38fW9k37LXoQ
 07SvXxhWdtlebDeq5R9n1akNfWU6XWlXGLNl+W0JIaLFx6OjD21n5rmjfcwjuaIaovvjqZzw35V
 anUbyeRRgyg8i5TMOMicqvsbj5ARHf+SDR4YtgMehxj4979yw03pVnPx31oFuRPIa/VVPYdT0+4
 tok+hgCTB67Y9f9J4YrCH8+htuWBxRSMQxRKBPgY1g5dtXZKRfg8GhhU4UXu8uQUc6nR3uBKSJO
 G1Y2CiMEPIN26mi+3CmOXgJ60fpjq56rHyXXW/5XUBaui021/xtrOnSnOHCVV2XmcLAWspaABTy
 Lf26kmSAPo+JxMoZHvCz1/VReCyHFxUjjsWN8/+9CaLryUlS0dosh6RUFm5q67C9+8AYWZ3oBLN
 lGjB5qAIVL2wdmcf3FuoBZAqN2Nbf8VGMry9L8JICd0bslI0YGijeMgMymDQkeGlrvGXB5MG7bR
 4XlynxB6+tHufnXguICN6brinz53da1JZKDNlnPvKeg6hieBQ72+4VMJlbXlJeSMJ4jT9B5wtfc
 HLEe5Me7oVFuHTkgZKPWXrFlof4hc9MT6no1by6ZHiDaxSseWZ+pTk2z4WqTI9HjxI+Xz2K8yyo
 fHkc/r4qS6go=
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id
 5b1f17b1804b1-4bdcf85c52fmr422224865e9.2.1798624980793; 
 Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm779880165e9.8.2026.12.30.02.03.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Date: Wed, 30 Dec 2026 10:02:54 +0000
From: David Laight <david.laight.linux@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: brianvv@google.com, brianvv.kernel@gmail.com,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com,
 linux-kernel@vger.kernel.org, decot@google.com, boolli@google.com,
 emil.s.tantilov@intel.com
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Message-ID: <20261230100254.0b176a3f@pumpkin>
In-Reply-To: <179805515025.179043.13007841585041018763@kernel.org>
References: <20261221194522.946791-1-brianvv@google.com>
 <179805515025.179043.13007841585041018763@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 19:45:50 +0000
netdev-bot+sashiko@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] The patch fixes one Tx completion consumer but leaves another
>   with the same hazard.
>=20
> --
>=20
> idpf: add read memory barrier when checking Tx completion descriptor
>=20
> This commit adds a dma_rmb() to idpf_tx_clean_complq(), placed right after
> the GEN bit check on the Tx completion descriptor. On weakly-ordered
> architectures, this stops qid, compl_type and q_head_compl_tag from being
> read before the GEN bit.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index aaa3ed3b744b5..5d43c68e866b8 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_comp=
l_queue *complq, int budget,
> >  		if (idpf_queue_has(GEN_CHK, complq) !=3D gen)
> >  			break;
> > =20
> > +		/* Ensure no other fields are read until GEN bit is checked */
> > +		dma_rmb();
> > +
> >  		/* Find necessary info of TX queue to clean buffers */
> >  		rel_tx_qid =3D le16_get_bits(tx_desc->common.qid_comptype_gen,
> >  					   IDPF_TXD_COMPLQ_QID_M); =20
>=20
> [Severity: Medium]
> Does the XDP/XSK send queue completion path need the same fix?
>=20
> idpf_xdpsq_poll() in drivers/net/ethernet/intel/idpf/xdp.c reads the same
> struct idpf_splitq_4b_tx_compl_desc through idpf_xdp_parse_cqe(). There is
> no barrier on that path:
>=20
> drivers/net/ethernet/intel/idpf/xdp.c:idpf_xdp_parse_cqe() {
> #ifdef __LIBETH_WORD_ACCESS

Why is that testing __LIBETH_WORD_ACCESS?
It should just be testing __LITTLE_ENDIAN.

I'd also hazard a guess that using 16bit accesses is always faster.
Certainly for BE you either want:

	if (le16_to_cpu(desc->qid_comptype_gen) !=3D gen)
		return -ENODATA;
	barrier();
	return le16_to_cpu(desc->q_head_compl_tag.q_head);

or avoid the two reads by doing the correct byteswaps.

If the hardware guarantees to use a 32bit write I don't think you
need anything stronger than barrier().
Oh and current coding style requires READ_ONCE().

David

> 	val =3D *(const u32 *)desc;
> #else
> 	val =3D ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
> 	      le16_to_cpu(desc->qid_comptype_gen);
> #endif
> 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) !=3D gen)
> 		return -ENODATA;
> 	...
> 	return upper_16_bits(val);
> }
>=20
> On little-endian builds, include/net/libeth/xdp.h defines
> __LIBETH_WORD_ACCESS. A single u32 load then gets GEN and q_head from the
> same snapshot.
>=20
> On big-endian builds, the #else branch does two separate 16-bit loads.
> Nothing fixes their order: C does not specify which operand of | is
> evaluated first, and there is no dma_rmb().
>=20
> Suppose the device writes the descriptor between the two loads. Could the
> GEN check pass on the new qid_comptype_gen while q_head still holds the
> value from the previous ring lap?
>=20
> idpf_xdpsq_poll() turns that q_head into done_frames:
>=20
> 	ret =3D idpf_xdp_parse_cqe(&cq->comp_4b[ntc], gen);
> 	if (ret >=3D 0) {
> 		done_frames =3D ret > tx_ntc ? ret - tx_ntc :
> 					     ret + tx_cnt - tx_ntc;
>=20
> idpf_xdpsq_complete() then calls libeth_xdp_complete_tx() on that many
> tx_buf entries. idpf_xsksq_complete() reports them through
> xsk_tx_completed().
>=20
> If the stale head is too high, XDP buffers the device may still be reading
> get freed or reported complete. If it is too low, buffers that were alrea=
dy
> sent are never reclaimed. cq->next_to_clean also moves past the descripto=
r,
> so the correct head is never read again.
>=20
> The IDPF Kconfig entry has no endianness restriction. This branch can
> therefore be built on weakly-ordered big-endian targets such as BE
> powerpc64 or BE arm64.
>=20
> In the non-word-access branch, would it work to read qid_comptype_gen
> first, check GEN, call dma_rmb(), and only then read q_head?
>=20

