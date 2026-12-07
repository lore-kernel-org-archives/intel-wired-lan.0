Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A3A606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 02:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QXIDzwXc;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hloerAY8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99A1A40684;
	Mon,  7 Dec 2026 02:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ps_l6_WvK92i; Mon,  7 Dec 2026 02:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B49B74067C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796610393;
	b=bubzUyoWZmUz2GwClst8Lf9UV91n2/uKRSWtHVPXg9DxSqm2g05krQXAAI2ukcHvMMOY
	 Nec95HUF+57gV7aJaf8t4WKyb3eq7M7+16a8ZYdLSBe8nWCoLpipihck62jsSPN1EgDgg
	 nNizheKe752nOtW/Q+KFEA0dNr1APxVMp6FUyebzzCvPqXo9NNeppIjW4PNzVvGtUzfYY
	 O3bAOm4fHnFUaKvFE9thk0VVJgNiBzFfJj6Xmf/TttwRX1gxE/3dJJCHjGgr7fSzFK8XJ
	 C6Uw3kUGAt9oTs2c3Wx7Ri2PsDZFE/By5vLSTN9MdVCmyc75KzOrKy1pNeeFhqCyoKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
	b=GqUZlUUyzbOoTPdSDfhg6JBKvug13lrLj8hxqLd9RsSFupnv3W+vGg5mRdS33qRT2QKG
	 3tA33jQjprFLKRLkRFnPb6E+GdH14iCQQn3ZIRXOdJKKc5bB0WRPek875juvS8XqdEWVJ
	 thY3phLz/YFbJE8RpVI3DgUkK5EBzmzMnTc1Vtc1nhkLjwIO34Ju2amRdXlmXfwH9PjLF
	 N5e97Ccof/9V+zF4gSVAFNp49R0qEyl51+EoAWfLtzLsuyOeDCty/9b0QpinEZaQZdm4L
	 KZXX+GgcEvMMFxUN0mY0uzfUYZX/mMuScSC+eNdgsVtCRGzSp42Xc4aCXu8TmJjy8Kw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hloerAY8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796610393;
	bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QXIDzwXcSQsQYmcnAhq+WC3un2QtdEfRiav7B920DE7jzft4SS1lUY6RbzCOCDCq3
	 0kQ3H+noUWDjbEe2ImSv3lW3F/1tt1lxklj2RnwrGlmQDUzK4KIaJpaJSex9/sth/+
	 c1TkCr7I4vTn+tCHvnx1aVf8YS1bdB+83aica/TyHatAcVSe6FaByBnh0j+jJuhsoq
	 WrcqsC/le1/rwoAukOJRTlX8KCQFHDF5eMNWeRDBiPbvXFj2GEf7yCb/Kl2hUi0lUI
	 rr1v9eLIMSSh0L52hwAchRb1DWpeA76I+8ptfNDXnaoA7FUdOfk/MhQHQyaq2/d5C+
	 s4OqxnUQie1Qw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B49B74067C;
	Mon,  7 Dec 2026 02:26:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 158E625C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EE0E64067C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkweXT6McgBa for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 02:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 042C54067A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::547"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::547; helo=mail-pg1-x547.google.com;
 envelope-from=3vrkwawykd0amwpk0wiqqing.eqokpvgn-yktgf-ncpnkuvu.quwqun.qti@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=hloerAY8
Received: from mail-pg1-x547.google.com (mail-pg1-x547.google.com
 [IPv6:2607:f8b0:4864:20::547])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 042C54067A
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:26:30 +0000 (UTC)
Received: by mail-pg1-x547.google.com with SMTP id
 41be03b00d2f7-ce1411068bbso536659a12.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 18:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796610390; x=1797215190; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
 b=hloerAY8rOjb32G4Nz7oE0HuH/2T+OBtLdPZ3G/6n+dKNDaF79gzr4Ui+caz4t7AHc
 eMWN4goVlCAFwZKmRkTNLzBLTexLzCvlXsvZOezvaDUIzjjMEdqitAevpMiCF4RAucsr
 3cmSntmBJORw6mqFbzB7qCcxSAWZWeHOlVZOp65nnd1WrF5U4QxmaZnu/mbube6xpCvS
 3G8EYK9aVCiztB2QSIIghDqcR0uZxjXsIaAIP4012Irvon9UnzZB1CzArMERZujwIb37
 HY5IAjcebDQx9pYm+40FpP8LT5jepZLIoRlm1Ih7Yb+iDHF7gK3s8yzTUNjEjg35K9/Z
 kxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796610390; x=1797215190;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZRbSHulJR0Q99KnvXHGlU7hvZF46wM9pTJ/2SA3R+EI=;
 b=PJ41yowFPbGNa5tjx6ETfRqWU5Vu1T+C+6rHYaxkobgn8cDpB4jCuAr7dbsitNVHs6
 kI4wS3y/No/yJwV9sFvGPnTb7pcOOjNouvRsxDcsNWSuux0cRbdTCXgiIG45gwJPmtAf
 8I5e2CUmIt+fGUTYXX1Xivaj0tTlTvO3clgvbalVBTXrS+y5BVFIMJqZh32avi41RCI+
 9DKFfAZ00w6cZtpnhH1LHAky2rdmniYnQ1LVwnrg59V/1J3jWh7ZOBlEWbCCUPSMW6MH
 vbhT7Uta3Cj01mJhQst4KZQ5kNK/MzbpiLBMXkle/plnDhw9YhiMJit+sp/49RoSn33O
 sBTw==
X-Gm-Message-State: APuU4Z9y3hrh70ObpGDstoG2ZXG81BbxXo2KtxndRzLSDkSselka3gm9
 RUCc2+NbfS3UCi0RQnlMh9oB6yqBqfSC2E3vLU4+aQXsiy/lleogmMj7W6B+4YV/cDwRMc0WEpP
 V2MbCtA==
X-Received: from pgjk1-n1.prod.google.com
 ([2002:a05:6a02:81c1:10b0:cc7:5400:3218])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8983:b0:3e3:37ff:3797
 with SMTP id adf61e73a8af0-41562125abamr7836006637.45.1796610389717; Sun, 06
 Dec 2026 18:26:29 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:29 +0900
In-Reply-To: <sashiko-outbox-251549@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205124319.2264197-1-kuniyu@google.com>
 <20261205124319.2264197-2-kuniyu@google.com>
 <sashiko-outbox-251549@kernel.org>
Message-ID: <axYZQ8Khu5n4iiFm@google.com>
Subject: Re: [PATCH v1 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 13:07:57 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] idpf: empty descriptors still count hsplit_buf_ovf in
>   idpf_rx_splitq_clean()
> --
>=20
> commit af024d94ffa2c65eeae02d75ee9e7e6166de24ad
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>=20
> idpf: Avoid double recycle on empty packet in idpf_rx_hsplit_wa().
>=20
> This commit guards idpf_rx_hsplit_wa() in idpf_rx_splitq_clean() with a
> non-zero pkt_len check so empty descriptors do not double-recycle the
> payload netmem.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index e3a68b4e97d59..c4fc046b041a7 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -3699,9 +3699,11 @@ static int idpf_rx_splitq_clean(struct idpf_rx_q=
ueue *rxq, int budget)
> >  		hdr =3D &rx_bufq->hdr_buf[buf_id];
> > =20
> >  		if (unlikely(!hdr_len && !xdp->data)) {
> > -			hdr_len =3D idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
> > -			/* If failed, drop both buffers by setting len to 0 */
> > -			pkt_len -=3D hdr_len ? : pkt_len;
> > +			if (pkt_len) {
> > +				hdr_len =3D idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
> > +				/* If failed, drop both buffers by setting len to 0 */
> > +				pkt_len -=3D hdr_len ? : pkt_len;
> > +			}
> > =20
> >  			u64_stats_update_begin(&rxq->stats_sync);
> >  			u64_stats_inc(&rxq->q_stats.hsplit_buf_ovf);
>=20
> [Severity: Low]
> Should empty descriptors still increment rxq->q_stats.hsplit_buf_ovf here=
?
>=20
> When pkt_len is 0, no header buffer overflow occurred and
> idpf_rx_hsplit_wa() is skipped, yet hsplit_buf_ovf is still incremented.
> Moving the pkt_len check into if (unlikely(!hdr_len && pkt_len && !xdp->d=
ata))
> avoids the extra nesting and prevents miscounting empty descriptors.

Indeed, will update in v2.


>=20
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205124319.22=
64197-1-kuniyu@google.com?part=3D1
