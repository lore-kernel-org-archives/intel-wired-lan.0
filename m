Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D6E606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 20:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CiqW80bk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNne+29M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7632D406CE;
	Tue, 22 Dec 2026 20:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cl3Id67GF9oE; Tue, 22 Dec 2026 20:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC87840705
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969777;
	b=Pr2ojfDHpHvxr39MvbomLWZLBxbLW9AlwtNXoP6aAtFxTjmKCz5ZgphyNi0WwGs02PLm
	 2J/T8TehIyIEZLVAnJbljZV5xF+WR4/ve3QGlAzr4gfyvGeaZSfgrkgSWNKoowWUZc2Hk
	 YUrrpp31vUPfEGpil/6PxFn3OI4XlJCdcx2ymkmxSP+B+uaK5Xz5dzwGmMf4C50QiP/y5
	 wTEHJIkBqdJkAf2DjGNJZB+0FTT0lGiHGqzyaofY8ktu25gfMYABaDHtlP+WBV4A/8lme
	 TKzgZ+KXN/c3ZUya0pSPIXWPN0OVsMcn7vx4ZNTJwRHtParDw9m44r4Z0VTytRXaWmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
	b=QZhyyTXUZTux1iSyrh5BPhq4kkTvm4l5fA0/+5xQ7YasLlhsZxN6blZWr5qQ85yPQfvO
	 u7nW7EcKdj43kaL2oHWnMeebToy4ipdztbJKROIlaquevKFoSG/+Yx3anRUN0veFJX1Sm
	 +/WgdF5OW0bqOMnn/cDQQdiXiar9Ee9fn4AfD9r3e6Bu34eTT0NKF1rB1WEZNqoh5Ln9B
	 ywImWEze0oU3pIOgWHbptN0fJ2yrVfZcs8Ib22o0SALLW6A/Sa5Nbn/kX1s8SBWSUYdBx
	 9/3WSSDU8Ihks30OAyDFxR3ce3CU8YKBGUHruQc1tOPXP+KzlDJVgvW7IfagyW1wOnA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797969777;
	bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CiqW80bk4afW1I+DgbrjmMm+hy19VRK13wNsRK49CGFPBeEFPGajGGNSFyGxTxheJ
	 DqDv8oqFYYqPU4RujL0b/sy1oS+fqwIDsbOJTiPTPELX6uLYTv56nFI7tV0cbD42Bk
	 MdSBm7JQhoeulbyD15RLgWndYRqR+7N/O/Bsgzed1Dtaculjt4diBbA14cVMEcRPPk
	 HMv45cxuk/i9wp3uu/7Y6jdIJ7bxwOupXYhG7zX8hpjMqNF+vf7hRqqiqhe93D6VzG
	 QRae+fi1xc1YtuT6thK23zEDdIogg0hEccDMg3QJ3B6syB7GMgNmyMUPXCu5D6m7Y4
	 e/UxrsZqMAkqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC87840705;
	Tue, 22 Dec 2026 20:02:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EC45E30A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D1BCF400FF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yk2SuXZvaB4A for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 20:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E0E2D40098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82f; helo=mail-qt1-x82f.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HNne+29M
Received: from mail-qt1-x82f.google.com (mail-qt1-x82f.google.com
 [IPv6:2607:f8b0:4864:20::82f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0E2D40098
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:02:54 +0000 (UTC)
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-5607be82928so14731111cf.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797969773; x=1798574573; darn=lists.osuosl.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
 b=HNne+29MPN9W026EpT+4WkO+6ZJacxF25gp0RyuyecqZbuXOXeChnwB7mX77Q+Dtyn
 KFhQKbvyhs+QDHM8h7kzIGIqAA48p4aeKDiAjU/H6qsnTR4zFJRnMKhtop00FX8KXwe1
 I/+S4pwyKJvnAL1PVEtkKutTDNwPUDmMBuqykcKiQkP0gVUIQDjdYZ+T0X0qGz7DX0eF
 nIIomT3YYT3hjGuuhW8t1eBeEaCM7XvKTZb7/SITAE3BrPYZEA9EKuuOnC3hiLrni01O
 Vi+0C/UKtB/k2pl0cJlRfA0GT2BYfKvJ427ymxGJZ+MH/jCORdZH6CxW3GyNRN99YmTw
 JCMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969773; x=1798574573;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
 b=dYCMUbV3cUIkiZtz2oSa7U00NcksvMvZ/bxyE5nDfVVPhiuJO6QAaIvcreR8tHqVJY
 fzIHKNJE9Qi6lsh3N4KUTt47NZSLwM0UK+ddFn+nsOx/9NIK5irFuYq4/IXsJn6tyelK
 DmNsiYY66rbC5mAn2P4zhz2f+Xkqc0Lsqh6l3d/yZdaDJ0hDA3OIcPQBObl3u7RxHzGi
 LeZAyfMaV+6lLmU0qvRMAormv0R+vWw+yAGfflb+yZfaYpKn2ZlGDwPERRV1mZIcyNEz
 j02y0vBEByajvNFj/H69tjVpw11qRz0H9nx7eP7SdgUzyU9eVfPz07LxdY8Q1V3C2r+X
 Xm2g==
X-Forwarded-Encrypted: i=1;
 AL+hErEF7Q/t4kXPcLvPCRG7g2PyErivTw+QOFnGJV0BmaabvKh7IV/WSnjlaQ1pXThLmYebNxlUYscQp1FSZcZ7EgI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGgCHdDbGTjtb4BN4whPY0gNGCe0yqnBBZXvad66uocnrg7CRGX
 +CoszWWzIqL7GgnQ5kdxMAFX6fy6noFSMmYd04cnRsUcRcKlwv+V9CMJ
X-Gm-Gg: AZFdTZcmGm8IrTFrUxQZBJ4fKoWdsTADbj42WXgHHfz7EaQLNil+euHCgGcICxfF22M
 /v3bU96MzaAhS9RUBPQrYT5Fz/g0vzcK76rRXHg3M7tg0hJR/1H1gV98hjwvhx80Q2OYsFpc5TO
 gjxcF/Nar6GD4SlUoS+gQ7qU0rlQv1HggzrWUU1NvGtULbCT5id+WAfDUgBE53Zf5VtnDkLwBbX
 hHYT+o0lg5XTd5BtZVFV29rlxea2QyJvsljGMeT4x2Puxsl6OJNeWwSaszenLltE4Zi10/nIEDK
 cWeY9sedpkqTrumfs72LM6Gf4kO5ZcWi43N0qJs4er3CXsIJjemQJNJBlawzNAy1xP7jvEAJkXF
 O8YN22g0RlhoNq4OLYk1NqM6PlHYQ6n3wRxWVCCNvZqmA2sFBmjJtwX8VlLF+BQBveQhuR6TIX5
 82BrTiCIdRUVKP7Jp1Q4lCtwSN+ypqBTQWhM2U4zxA1yihrhWxVPDYjmrT+vF6Vy2+AzFytFgNJ
 XjBoE29paBs4Z9DELASE+1Yv5c0Re0jNAT8X3iu0InrOLrGV083/Tzn62z9MZqfLL41rKDhW5jb
 lIeVGq5+xipDAYfsnoLx0OMHlfKQKACxfVTr
X-Received: by 2002:ac8:5d4f:0:b0:560:70d0:999b with SMTP id
 d75a77b69052e-5608f509c70mr64365101cf.67.1797969772718; 
 Tue, 22 Dec 2026 12:02:52 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-560813f7c3csm56819561cf.28.2026.12.22.12.02.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 12:02:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:02:50 -0500
Message-Id: <DNRJ39YAUK7K.1BX0GRYQUEQKU@gmail.com>
Subject: Re: [PATCH iwl-next v2 07/14] idpf: psp: add support for psp rx key
 allocation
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
 <20261216102331.1525250-8-stani@google.com>
In-Reply-To: <20261216102331.1525250-8-stani@google.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for allocating PSP RX keys on demand:
> - Introduce VIRTCHNL2_OP_PSP_ALLOCATE_KEYS (560),
>   enum virtchnl2_psp_allocate_response_flags,
>   struct virtchnl2_psp_allocate_keys_request/_response and
>   struct virtchnl2_allocate_psp_key_v0/_v1.
> - Implement idpf_send_allocate_psp_key(), which allocates one V0 RX
>   key with a synchronous request, validates the reply (key type,
>   keys_size_bytes and length) and wipes the key from the mailbox
>   buffer. The key, its SPI and the generation of its master key are
>   returned in struct idpf_psp_rx_key.
> - Implement the rx_spi_alloc PSP device op. It gets the adapter from
>   the netdev of the PSP device.
> - Keep a copy of the vport ID in adapter->psp.vport_id: the PSP requests
>   are sent without vport_ctrl_lock, while a soft reset rewrites the
>   vport and a hard reset frees it.
> - Wipe the RX keys of late replies, which libie passes to
>   idpf_recv_event_msg() after the request timed out.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Minor comments. LGTM overall.

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |  3 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 43 ++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  6 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 20 +++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 82 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  3 +
>  include/linux/net/intel/virtchnl2.h           | 78 ++++++++++++++++++
>  8 files changed, 237 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index 4491ab610c56..bb6bb1b0e666 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1145,6 +1145,9 @@ static struct idpf_vport *idpf_vport_alloc(struct i=
dpf_adapter *adapter,
>  	/* fill vport slot in the adapter struct */
>  	adapter->vports[idx] =3D vport;
>  	adapter->vport_ids[idx] =3D idpf_get_vport_id(vport);
> +	/* Copy for the PSP requests, which are sent without vport_ctrl_lock */
> +	if (IS_ENABLED(CONFIG_INET_PSP) && !idx)
> +		WRITE_ONCE(adapter->psp.vport_id, adapter->vport_ids[idx]);
> =20
>  	adapter->num_alloc_vports++;
>  	/* prepare adapter->next_vport for next use */
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 1164698a7060..50ef5c037a38 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -100,6 +100,9 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	/* The counters cover the time since the core init */
> +	atomic_set(&psp->keys_allocated, 0);
> +
>  	WRITE_ONCE(psp->enabled, true);

I don't have any familiarity with idpf, but this looks like the kind of
thing where a store release would be needed.

>  }
> =20
> @@ -122,9 +125,49 @@ static int idpf_psp_set_config(struct psp_dev *psd, =
struct psp_dev_config *conf,
>  	return 0;
>  }
> =20
> +/**
> + * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
> + * @psd: PSP device
> + * @version: PSP version
> + * @key: filled with the allocated SPI and key
> + * @extack: netlink extended ack for error reporting
> + *
> + * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
> + * request.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
> +				 struct psp_key_parsed *key,
> +				 struct netlink_ext_ack *extack)
> +{
> +	struct idpf_adapter *adapter =3D idpf_netdev_to_adapter(psd->main_netde=
v);
> +	struct idpf_psp_rx_key rx_key;
> +	int err;
> +
> +	/* Only version 0 keys are allocated, see idpf_psp_register() */
> +	if (psp_key_size(version) !=3D sizeof(rx_key.key)) {
> +		NL_SET_ERR_MSG_MOD(extack, "Unsupported PSP version");
> +		return -EOPNOTSUPP;

PSP core checks this. I think you can remove this.

> +	}
> +
> +	err =3D idpf_send_allocate_psp_key(adapter, &rx_key);
> +	if (err) {
> +		NL_SET_ERR_MSG_MOD(extack, "Failed to allocate RX SPI and key");
> +		return err;
> +	}
> +
> +	key->spi =3D rx_key.spi;
> +	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
> +	memzero_explicit(&rx_key, sizeof(rx_key));
> +
> +	return 0;
> +}
[...]
> +/**
> + * struct virtchnl2_allocate_psp_key_v1 - Allocated PSP V1 key entry
> + * @spi: Security parameter index
> + * @pad: Reserved/padding
> + * @v1_key: 256-bit key
> + */
> +struct virtchnl2_allocate_psp_key_v1 {
> +	__le32 spi;
> +	u8 pad[4];
> +	u8 v1_key[VIRTCHNL2_PSP_KEY_SIZE_V1];
> +};

nit: IIUC the driver at this point only ever advertizes v0 in its
psp_dev caps, so some of these v1 defines are probably not needed unless
they are for something like aligning message types for FW ABI.
