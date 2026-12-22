Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C1606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RqSd6frx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgNvykOe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C590607C5;
	Tue, 22 Dec 2026 21:24:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3JjvNBxdK8If; Tue, 22 Dec 2026 21:24:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0D7CB6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797974674;
	b=C+Yxpu5a+XR4hx02CHsx2zln3Uj42Toqw0YCqxM37e6SUYMPfL0ONzmWpouI9wQlGsPh
	 NDp1OybmtzD5EWiTxvUCjW/kDEl+QDQwXp3Pfci7C2/zxcJ7ePJ7mjSQo8BggebxTaUCL
	 E0bDHTRvTxP+3Exo5712Wk3wcB6o6x/jWjII9/lxlDhcN0mhKi9RlyfcXqHCTDKXCsq0r
	 iM1vvw9BRb3aT0FRli7bAIrIjiPg2tt0AwPIUBezzLEazOHwC98ruPjhsQka8aG71UVZJ
	 bgP9CA7KxirTIoEItEJ7IyIWs3ARq/+4QP/ckUeGJ7UFmm5PObGyGHDbPIRN6Za6eDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797974674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
	b=rh4zBX1MrMFnXJc9t+GPOWp2GWYTrLfU1xFMq+0u+EUx4QKPnyvux3nPxiZOF7XNidXc
	 qqiL8wydazoj5eIZOJZCSaR2rhCuf+kXXw2vbh5lrgamDlJQufJn7hXsDYBV2KwonKEcV
	 ce+O+dSR+ZJov1thG6nS5JG+K4LVaHZVve/hOAMjMhO43AD6PTfKE5wQraUrrd0sHHwna
	 fIkEPGOmoodp0taHw3Hu4TFkfl7zLT6nm//NfzfvdmGPakCSiOzRf2BZKdLSTkNI0UNTB
	 fzyGL7XM72aXqwOqifhhcCqzMDl/sEZ+7p5N94E9g8dPCrhbp5UmoWQBvMDZQ1bOptw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797974674;
	bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RqSd6frxPbOx2yjYZKgCwS3cX4j/ZgLbjdchof4ggIonBcmNIO903QVFn9UZRoCmo
	 xwEYksiALVRKPwaXsOBUhrbDM/FwsVtCW0ztzfwRE7lCwsyilF8nlaDCKQDQfIL2RP
	 KtHRYVIX5DjX7IfrFddI1fwUrAXSPej23Fsy1b/wf9juF3WzSB+8kV6LpkqH8P9Fpz
	 5j3iAV/zKn4d85gCh5KzSkNKPnXt1rOVLQjFCziZqw34dL/mmAAOOyyn4/nU7xY5Ly
	 XccXlWs8h7URIIhX0vRILgpeWqxP0gRLTlwX69ZYfm4F5Pb33l7iAGCRNU5LfcEBIP
	 6dz6KKHag2Daw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D7CB6078F;
	Tue, 22 Dec 2026 21:24:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6472875
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:24:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 49C8480E27
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:24:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NKKl7au89Kpa for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:24:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97FCE80E25
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XgNvykOe
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 97FCE80E25
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:24:31 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-94b0803169eso108070185a.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797974670; x=1798579470; darn=lists.osuosl.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
 b=XgNvykOex61epRThSJLp1rHmgAJtPFzRspUWxF6DTeMfZqvRpV7MHMPVYV8qg4WQxJ
 vDvDoe0FkF+wdMFFp+mwOWTvP0ZrnNOcO3lVynsWmPlrSzCgSzQ5M1F1/XtdOvg+I2c1
 zW/8kE6KNl08XXk83+86EftE03x5+CuYVtmu4UtOlGr3fTDudskikk/qGQwUfU3vrwYN
 j614EzjrYx1nWxygcOZKt/RD0qIhkXD/VQ5Z4Z2W+K2CX5u00544ihG2AexJ4uz76kdK
 bjhOxil6hzdsfBflyiKBRt1we/jHJvJrrmFnHdJE835H6oXBEnYfWaxUQRwhTIkYo2i8
 lPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974670; x=1798579470;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0JjBUE76RcgnZyWq4t20RGn10anypf93rb+MYZJC774=;
 b=h2/2NimFrOnOz+LidZc37y395iIubYZ+hnYvGfW+BK9LTEonlC+Eqt8Dzf7DOSoQ2o
 7HRleziV0W9XvNdHqRk4VKV4MalX1NSiceSEkWmopRowxYlYust48K/vgSYlQmCk70gC
 aoD6HOT9d7tdeahi87XqIcjPk68y0kecuoxoVRmharlS44QrXnQ9I7ObPgvrSxq4ijHv
 mmePLjPsAt2nYgJTbIueDYvMWQvgdHhtKsD9gYPmjsJHMrGpYIc8Md5KgYXHNx1e2FmX
 +A85q/XUePt8VqXuYo85yOD63CchmqEDVk0SU1JV8J/jIdP0wzeyVZHIG2FKJsoUVhGK
 K2Zg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgJgqWy1VlzCZL7EOvnCz5qssTvicwmHNYEgEKGLELim0kCx67LiTUF4vCDAbnByM/5H9nT8iz+qN4JbH13u0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGwGURMs9w/jSfhYfZ0ekWUwn3x+a5mG5G2p5hcgadWWPDpw+ku
 B/RPdonVa4bz+z26yeQFcI6fStq6cRmXmWTC43Yg+t/3A5VQzy7dONG1
X-Gm-Gg: AZFdTZfLPrwcqSKPiv4LIpj1XCX1wiTYaToz1gKw933kLwOD87510KPE8S5hhIRd088
 ZefFyZqiQBazzZ8IyrdOLaGhb/SHwvNvghEXNjAqVGa4X1VpwCTcZ9uImF/L7Tzj0ztetiABxCc
 T34AA5HuXLAED/jo4l3V3jy80nbkSCwDPnmG3awmNDHX96wQD+Pvnmo1c2kzt0FIkKzsL9ku3eg
 xGBrSS8zvG7hIuWsL+yL9rBxqYbEYdUIfXsnkQfVse+lldP4ER/H+DPOzSn5xgPxSkE4D+IY1ni
 qlVciJF+vYtUdJSx7LP4tbPVv9rv06jqBrIkwL6hg9zgnSoRN1im6wCpxfoZk7WXL3HT2Cxnwfq
 /0v2cBY1gCSeZRPO0TlT7wUUvmQ3AgnSUQwD9S6mRExrztvMYUFDofyzb3nJTPfjeF/aLTM02p+
 0YTV0GTNfsc6Ykywz6tze5QbrnIfywTBoXnOciaEbh76tzAmulZLnfud5DVQrEraLKvuUdMSzDT
 ynpKXtriN+BQy8dsXqRxbPFuex/kB+Hoi1qiMp9EVuX6hw+7SFEQjQORIv5QxTzbozZTL1gUBZ1
 o4IM5z2wJjYRjNJA3iIq3q56HQ8kaYJutm3x
X-Received: by 2002:a05:620a:3726:b0:953:f9bd:d7e3 with SMTP id
 af79cd13be357-9562b83ebbamr650887285a.40.1797974670011; 
 Tue, 22 Dec 2026 13:24:30 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42b27csm888907385a.20.2026.12.22.13.24.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:24:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:24:28 -0500
Message-Id: <DNRKTRZCAZW6.2YZDHOICBTBQA@gmail.com>
Subject: Re: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key registration
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-15-stani@google.com>
In-Reply-To: <20261216102331.1525250-15-stani@google.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add idpf_psp_queue_insert(), which queues a TX key for insertion:
> - The key reserves a SADB entry, released if the insertion fails, or
>   once its SA index was deleted. An SA index that couldn't be deleted
>   keeps its SADB entry, as does the SA index of a late insertion reply
>   until it is deleted.
> - New TX keys are refused with -ENOSPC once the SADB or the insert
>   queue (IDPF_PSP_INS_QUEUE_MAX keys) is full. The RX SPI allocation
>   isn't refused then: an RX rekey needs no SADB entry.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 55 +++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  2 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  4 ++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  4 ++
>  4 files changed, 65 insertions(+)
>
