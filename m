Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0EE606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7wNHwZ2s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHC+ORUE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57D2960AC2;
	Tue, 22 Dec 2026 19:24:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjoFjqT0cg71; Tue, 22 Dec 2026 19:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6440F60AB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797967470;
	b=UlL1kxrtXKnBFucce1rxX4dQypkozwYuBV4cRQgY8utXpzjrY7okBZq/KlIdx62omOpV
	 jRwOKFNGcOasugdeGRxSZ0ANv0jgr+JNyA7UI4cVOeTlFySW+mp7HFTpy2DzJvEAGNYgz
	 kqGNypr25zFBLqJZ33MIISANFPU2IMXj2pKWy5jAzQLAmtf3qeVvlPFA08zNE7KXzHHSL
	 3Pna5D/3HbN0g/opPjKAw/E0lfhDp90/Hp74NA0Uc/ilUBLePS39/q+PNfA5gD7C6uu/Q
	 PMrMZPiHQI11A1HHrMPZgWW4ocmVlGX9Py1ICN1+2wQwLq0w2VVPyFlI82UKo/Ecd2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797967470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
	b=nTID9eStx9S4g9GwcoFd8YIJYmNBDpVbiqwajfg6APBCyST9JQZRH0dkrd3FuxDr9U8J
	 Tj9ceqTyVqdj8iJfK/c1pK+8w2Kypi0a0ojotK0GERiV9l/vE+jA2I6ByFfnAYTCV8FO4
	 hqxMF+l2bOk/T2vijmAXapvFhzZLaXZNvcByLjZ8KHnTdZzGhESkQAH8K4ON7Fc6QNBxM
	 Cctoy3u6HbzSLphyqShpSLQWCBWrT4kU6mSLeC/qbBgXzK2X2XteQkfNz8h2Kli5oEUZE
	 C4ubUqMOn5b5xO03DtluJzh+Xzx+ywHBV9W2ACA3txbhWWASpliyS7eaF5bD3kckHqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797967470;
	bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7wNHwZ2sUS51+HRAtYylKCPVZBk2fvibIx+wTZE7xq5NDVzyK2dlKSabwXSHSKUfs
	 IB9Z3gvAg7FkI6H/TYb2gbEBGFM4vN/IVdyZ2XdWzquqE+r2YN4LEAlM8tOnC4X+YC
	 jbXOomZUl/WemyhOsuNXajXEwQN6pctjOk670Ltd2bSM0aEoYVqBARU0+Eo835bWZe
	 o7Fd3RBb1lJInlKj8Eo77ulMy0Ykr+zKYTmdtwfJx+6uWDh9nyFDbOpb56y/ESESdK
	 oFQbemUobqnpx90fZ9VDch7MeQpclfxU83Me/EbniwzMcNWAiKOWepMwf5m7ihriOR
	 cX+IFSO19NAXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6440F60AB9;
	Tue, 22 Dec 2026 19:24:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B733105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:24:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 710D4400B8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:24:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RtYd8z62MBUl for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:24:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4802840098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f2f; helo=mail-qv1-xf2f.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QHC+ORUE
Received: from mail-qv1-xf2f.google.com (mail-qv1-xf2f.google.com
 [IPv6:2607:f8b0:4864:20::f2f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4802840098
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:24:27 +0000 (UTC)
Received: by mail-qv1-xf2f.google.com with SMTP id
 6a1803df08f44-9264e17585dso3465466d6.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797967467; x=1798572267; darn=lists.osuosl.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
 b=QHC+ORUEjG6gwtXXWM4jYn7WD66PEqAUfRZUNz82olmH10TRg4kNNRJAfYPoeaaej0
 WamDctzyUkFWtemho8N+Z+f+MYIsJBbAXbUTMoBPgWr33pdezwD0R9AYfH0wmm9hrJDg
 E7hPkA5Vz50S7JQcrZ1ac7/ipQxdxe1O1dVha3E26qH1KBga0brsu7o/vBnLbPP+DwWD
 JFqL0lAOOnxZ8UWkfPEpI/s6ugmiFY5JiMFUnRs1Bypy6A1INiXJ+Ny9Xp91tGuKJTTV
 4WvvtGo3chKK7pb/wbjt0xRBqij3TccRmFLz56rWJBG2O12kjAfIa6f2Z8o2qu7BKcvs
 WU0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797967467; x=1798572267;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9s6HVGd3vwk/YTmxcuV0Ma4/TFJGiBCQxGwAEfH2kl0=;
 b=eVgRj9A0UZuPF2GuGpQM66plEbrnEoNb0l+fEr4leQt6uVsUx8O0QyF55X9leNw0A3
 erw7xBlHu/ozNM13PgYaU6TuaQbis0vXdCKYAbkIRPIjomUWrKLrPKovteGZau6/Q6Ly
 VW6YE7i6wGO4R9gi7v2XoIdgBx1w+VLVgspzjQFQQ2BH+upy9bXuCaKjQPZ5yIUOh2J0
 Oyb0ccHwJCP2qjKbRCJ81e1wiIRZYzjP6Gih7MpdOxVcYGvLDAXr1Pgj4GWpkEmmn6UH
 XYT5No5P4Mf8GpVZ8kh5Ilp9vHjFT2bQbBFEdNAVaHXFN8WJoKukvID8s9OqxcVVZcqJ
 1HzA==
X-Forwarded-Encrypted: i=1;
 AL+hErEaRol6TX0Ckf7NXFplXpyUMfXp2jN3msBdAn2ALpG5ri98tqr540UuDHRJMjx4NsvqtqdtCwPaIO7mIcohAns=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEVwAk/Qj8vY0sfxjkYLfoGKYJDMLbd24h4XHnACSDnPD4e/B2t
 eVzk3XCcgG9u5v0pxPMvO/ABLIrUX7A/6eUztqmXdXvPJ4TE+KbJbZTg
X-Gm-Gg: AZFdTZdbsLLS/O8zWHp79DkJ7q1Ay4UNtbzMoY62Y4o+WNQJpdizyWacqix4uxNI+m/
 7cRvywJjyfy9vNh/m5WwPiqjbpJo4bg3Vgssc4oSE/2C8oqg/i+4XdZYs47rwAFC4It/sLykNVa
 /1TivlNrc3kFNU2IYJPRKh7Diaa3hTbEwYv520EKujdRaVEdV1uFqGytu/XzMtJ/wGvGCb9QUCf
 vrBPjJ/2FYYhnG7DqizHfKoIdd5Nq5JWXjTX65LJyuB3DedvpvLyoA11FtWq520rMwRAJVqqr6+
 orsbK1LGSAF6yrJrsqmI1fa2dmsZBiTqcgQm/VhJQ53iQSdguaZS+yFYi2qK6fkm817hYJ4+Mxm
 rU/I8tjiDnhta7sWpa5bprb3z8koAkDjUiVig/JPjJwpNgtznipVdW4OwXuu2KBf1s8xLV0AzZT
 OACLJpRSYY5+atbnP5dFZg4j6Eol4MylfhKqsV/+Aqjfe65Re5BZ2VFsY3aDFid5yPX9Eq9CLLz
 TiV3nhi7MpVbmWPdttwXY8Ho13qsNGwCpwGl5PMy3aiqua077mXZtmGVgbhfhUgz+OBsPGRWofd
 OzqY1HLbwXAeuFpjoQFhXlR/Y+36t+f+CI1w
X-Received: by 2002:a05:6214:230b:b0:924:963a:63d0 with SMTP id
 6a1803df08f44-9249fe7e269mr62043976d6.54.1797967466793; 
 Tue, 22 Dec 2026 11:24:26 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249900e86esm43088926d6.12.2026.12.22.11.24.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 11:24:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:24:25 -0500
Message-Id: <DNRI9USFNIM6.2QMTS2MKNKZK8@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>, "Aleksandr Loktionov"
 <aleksandr.loktionov@intel.com>
Subject: Re: [PATCH iwl-next v2 05/14] idpf: psp: add support for crypto
 capabilities
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-6-stani@google.com>
In-Reply-To: <20261216102331.1525250-6-stani@google.com>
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
> Add support for negotiating the crypto offload capabilities:
> - Introduce VIRTCHNL2_OP_CRYPTO_GET_CAPS (564),
>   enum virtchnl2_cap_crypto and struct virtchnl2_crypto_get_caps.
> - Implement idpf_send_get_crypto_caps() in the new
>   idpf_psp_virtchnl.c and call it from idpf_psp_negotiate_caps() in
>   idpf_psp_init(). PSP stays disabled, without failing probe, unless
>   PSP crypto offload and SADB entries are granted with a 21 or 26 bit
>   SA index width, and the SA indexes of all the SADB entries fit in
>   the width.
> - Store the SADB size and the SA index width of the adapter in
>   adapter->psp.sadb_entries and adapter->psp.saidx_width.
>
> Signed-off-by: Stan Iliev <stani@google.com>
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/Makefile      |  2 +-
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 61 ++++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 10 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 71 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   | 13 ++++
>  include/linux/net/intel/virtchnl2.h           | 26 +++++++
>  6 files changed, 182 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
>
> diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ether=
net/intel/idpf/Makefile
> index 3162ea913417..8db28c228e04 100644
> --- a/drivers/net/ethernet/intel/idpf/Makefile
> +++ b/drivers/net/ethernet/intel/idpf/Makefile
> @@ -21,7 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+=3D idpf_singleq_txrx.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_ptp.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_virtchnl_ptp.o
> =20
> -idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o
> +idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o idpf_psp_virtchnl.o
> =20
>  idpf-y				+=3D xdp.o
>  idpf-y				+=3D xsk.o
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 16b5354b02c4..8d371a3a446a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -3,6 +3,59 @@
>  #include <net/psp.h>
> =20
>  #include "idpf_psp.h"
> +#include "idpf_psp_virtchnl.h"
> +
> +/**
> + * idpf_psp_negotiate_caps - Negotiate the crypto and PSP capabilities
> + * @adapter: private data struct
> + *
> + * Query the crypto and PSP capabilities granted by the CP, check that t=
hey
> + * cover what the driver implements and apply the negotiated values. Mus=
t only
> + * be called if VIRTCHNL2_CAP_CRYPTO was negotiated.
> + *
> + * Return: 0 if PSP offload can be used, negative error code otherwise.
> + */
> +static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
> +{
> +	struct virtchnl2_crypto_get_caps crypto_caps =3D { };
> +	struct device *dev =3D &adapter->pdev->dev;
> +	u32 sadb_entries;
> +	int err;
> +
> +	err =3D idpf_send_get_crypto_caps(adapter, &crypto_caps);
> +	if (err)
> +		return err;
> +
> +	if (!(le32_to_cpu(crypto_caps.crypto_caps) & VIRTCHNL2_CAP_CRYPTO_PSP))=
 {
> +		dev_notice(dev, "PSP crypto offload not granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (crypto_caps.saidx_width !=3D IDPF_PSP_SAIDX_WIDTH_21 &&
> +	    crypto_caps.saidx_width !=3D IDPF_PSP_SAIDX_WIDTH_26) {
> +		dev_err(dev, "Unsupported PSP SA index width %u\n",
> +			crypto_caps.saidx_width);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	sadb_entries =3D le32_to_cpu(crypto_caps.num_sadb_entries);
> +	if (!sadb_entries) {
> +		dev_notice(dev, "No PSP SADB entries granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* The SA indexes of all the SADB entries must fit in the width */
> +	if (sadb_entries > BIT(crypto_caps.saidx_width)) {
> +		dev_err(dev, "%u PSP SADB entries don't fit in %u bit SA indexes\n",
> +			sadb_entries, crypto_caps.saidx_width);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	adapter->psp.sadb_entries =3D sadb_entries;
> +	adapter->psp.saidx_width =3D crypto_caps.saidx_width;
> +
> +	return 0;
> +}
> =20
>  /**
>   * idpf_psp_init - Initialize PSP offload
> @@ -18,6 +71,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  {
>  	struct idpf_adapter_psp *psp =3D &adapter->psp;
>  	struct device *dev =3D &adapter->pdev->dev;
> +	int err;
> =20
>  	WRITE_ONCE(psp->enabled, false);
> =20
> @@ -26,6 +80,13 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	err =3D idpf_psp_negotiate_caps(adapter);
> +	if (err) {
> +		dev_warn(dev, "PSP disabled, capability negotiation failed: %d\n",
> +			 err);
> +		return;
> +	}
> +
>  	WRITE_ONCE(psp->enabled, true);
>  }
> =20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 2edb114784c1..3a9e40284106 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> @@ -5,15 +5,25 @@
> =20
>  #include <net/psp.h>
> =20
> +/* SA index widths supported by the driver, negotiated per adapter with
> + * VIRTCHNL2_OP_CRYPTO_GET_CAPS, see idpf_psp_negotiate_caps().
> + */
> +#define IDPF_PSP_SAIDX_WIDTH_21		21
> +#define IDPF_PSP_SAIDX_WIDTH_26		26
> +
>  /**
>   * struct idpf_adapter_psp - PSP offload state of an adapter
>   * @enabled: PSP was negotiated with the CP in the last core init, see
>   *	     idpf_is_psp_ena()
> + * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
> + * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
>   * @psp_dev: the PSP device, see idpf_psp_register()
>   * @caps: capabilities of @psp_dev
>   */
>  struct idpf_adapter_psp {
>  	bool enabled;
> +	u32 sadb_entries;
> +	u8 saidx_width;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> new file mode 100644
> index 000000000000..65f7a9f63f90
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -0,0 +1,71 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include "idpf_psp_virtchnl.h"
> +#include "idpf_virtchnl.h"
> +
> +/**
> + * idpf_print_crypto_caps - Print values inside virtchnl2_crypto_get_cap=
s
> + * @adapter: Driver specific private structure
> + * @caps: Pointer to virtchnl2_crypto_get_caps structure
> + */
> +static void idpf_print_crypto_caps(struct idpf_adapter *adapter,
> +				   const struct virtchnl2_crypto_get_caps *caps)
> +{
> +	u32 num_sadb_entries =3D le32_to_cpu(caps->num_sadb_entries);
> +	u32 crypto_caps =3D le32_to_cpu(caps->crypto_caps);
> +
> +	dev_dbg(&adapter->pdev->dev,
> +		"virtchnl2_crypto_get_caps: crypto_caps=3D0x%08x (PSP=3D%u), num_sadb_=
entries=3D%u, saidx_width=3D%u\n",
> +		crypto_caps, !!(crypto_caps & VIRTCHNL2_CAP_CRYPTO_PSP),
> +		num_sadb_entries, caps->saidx_width);
> +}
> +
> +/**
> + * idpf_send_get_crypto_caps - Send VIRTCHNL2_OP_CRYPTO_GET_CAPS request=
 to CP
> + * @adapter: Driver specific private structure
> + * @caps: Output buffer for virtchnl2_crypto_get_caps
> + *
> + * Request the PSP crypto offload. Must only be sent if VIRTCHNL2_CAP_CR=
YPTO
> + * was granted.
> + *
> + * Return: 0 on success, negative on failure.
> + */
> +int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
> +			      struct virtchnl2_crypto_get_caps *caps)
> +{
> +	struct libie_ctlq_xn_send_params xn_params =3D {
> +		.chnl_opcode	=3D VIRTCHNL2_OP_CRYPTO_GET_CAPS,
> +		.timeout_ms	=3D IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
> +	};
> +	struct virtchnl2_crypto_get_caps *send_caps;
> +	int err;
> +
> +	/* Too large to be sent from the stack */
> +	send_caps =3D kzalloc_obj(*send_caps);
> +	if (!send_caps)
> +		return -ENOMEM;
> +
> +	send_caps->crypto_caps =3D cpu_to_le32(VIRTCHNL2_CAP_CRYPTO_PSP);
> +
> +	err =3D idpf_send_mb_msg_kfree(adapter, &xn_params, send_caps,
> +				     sizeof(*send_caps));
> +	if (err) {
> +		dev_err(&adapter->pdev->dev, "Failed to get crypto caps: %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
> +		dev_err(&adapter->pdev->dev, "Invalid crypto caps reply size: %zu\n",
> +			xn_params.recv_mem.iov_len);
> +		err =3D -EIO;
> +		goto release_rx;
> +	}
> +
> +	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
> +	idpf_print_crypto_caps(adapter, caps);
> +
> +release_rx:
> +	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
> +	return err;
> +}
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> new file mode 100644
> index 000000000000..cf82ac9182ef
> --- /dev/null
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#ifndef _IDPF_PSP_VIRTCHNL_H_
> +#define _IDPF_PSP_VIRTCHNL_H_
> +
> +#include <linux/net/intel/libie/controlq.h>
> +
> +#include "idpf_psp.h"
> +
> +int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
> +			      struct virtchnl2_crypto_get_caps *caps);
> +
> +#endif /* !_IDPF_PSP_VIRTCHNL_H_ */
> diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/inte=
l/virtchnl2.h
> index 926396e4410c..9df7e417e2ce 100644
> --- a/include/linux/net/intel/virtchnl2.h
> +++ b/include/linux/net/intel/virtchnl2.h
> @@ -84,6 +84,8 @@ enum virtchnl2_op {
>  	VIRTCHNL2_OP_ADD_FLOW_RULE			=3D 551,
>  	VIRTCHNL2_OP_GET_FLOW_RULE			=3D 552,
>  	VIRTCHNL2_OP_DEL_FLOW_RULE			=3D 553,
> +	/* Crypto/PSP opcodes */
> +	VIRTCHNL2_OP_CRYPTO_GET_CAPS			=3D 564,
>  };
> =20
>  /**
> @@ -1819,4 +1821,28 @@ struct virtchnl2_flow_rule_add_del {
>  };
>  VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_flow_rule_add_del);
> =20
> +/* Generic crypto offload types */
> +enum virtchnl2_cap_crypto {
> +	VIRTCHNL2_CAP_CRYPTO_PSP			=3D BIT(0),
> +};
> +
> +/**
> + * struct virtchnl2_crypto_get_caps - Crypto global capabilities
> + * @crypto_caps: See enum virtchnl2_cap_crypto
> + * @num_sadb_entries: Number of SADB entries of the function, not shared=
 with
> + *		      the other functions of the device
> + * @saidx_width: SA index width in bits
> + * @padding: Padding to 256 bytes
> + *
> + * Request and response of VIRTCHNL2_OP_CRYPTO_GET_CAPS. On input @crypt=
o_caps
> + * holds the requested capabilities, on output the granted ones.
> + */
> +struct virtchnl2_crypto_get_caps {
> +	__le32 crypto_caps;
> +	__le32 num_sadb_entries;
> +	u8 saidx_width;
> +	u8 padding[247];
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
> +
>  #endif /* _VIRTCHNL_2_H_ */

