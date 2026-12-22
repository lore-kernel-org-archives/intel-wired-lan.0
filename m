Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B672606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DjatOOji;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxV/1Zby
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD21B40534;
	Tue, 22 Dec 2026 19:29:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RgGfdweSwJ3d; Tue, 22 Dec 2026 19:29:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E7D044052E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797967760;
	b=JpGW5OSfxKIZ14gJnjCq2oCIV4Z19TByrTa40vsVVvUR3bgGRrO4/AcJFvXIq4E6bCoU
	 GfXb6V1wToNfXkfzqeNUH7s7/jE9nw5Lyn0Eg1MAzRrFZ8fEVUWS8t1+69+gnKNwoBjG0
	 +AHSm+a4HpvUWjR8HnmiU4MPk31n41dJ1rMDVwzHt+7czL6gWR1BisvX9q1hHvuY8lYV3
	 XmBQuTfNZkN19XmHRiTCYapitY6hiIlXxSH19D7WpuwvfjIagFoeV7hSquH46lXMHiMa6
	 W86qLmulHNaf2L8yRFOHnAPWXhyvrlOxHm+A2RotyFq4jg49LWdQyK0KeW8nIdvSvVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797967760;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
	b=qeI6i1BlZAfETjPHMJ9S8OcfExYGDv0wHWVU1/SzFkB0SKEJ7E56VmYu5ryAiq5Rnp8M
	 Y3kAbOyv9P4X7mWKZ83LKhiPQZeGSpXyv0daqhcuRKXCTOPqKKuO6G2Td/8O31CqyX2bf
	 neujmiR0bCcEXTjFsz8wmcQ6UCFEFjJXrZdW5OkXsHFuGiY+L7QPsoqndQ3ny3WY9WpHO
	 exxBXZ07Ue6U3wOhZuMjUymU5tF5yzGt02lWp33YdPViORKYwdUj/YCt48N+uTesAlluw
	 NviU4E5ibhmTtSVxh1viYt9fC7G7EAJo5W4eI4/icjIpBxvLiB+f6JsAyicNiLUBwyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797967760;
	bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DjatOOjitqWSVRY0VhpO5bpbDCUChcGc1s8KtJ2X58RwXZNiJaZEKOs14LqmnKcUE
	 uZkj7wzMY02CDwpGuQuU8Vhf9NIevbhwNcHSz3GO6XiMhrhH2X8z/PUBzjBGlrLDFM
	 htZ8XzsBuwqkGVYSjee7HA3HhO1Eh32KD3y9U78UlZYaMmAJ6+0SoWFbxwupjYyaUm
	 UPD70Ed31z7hIlAJbCB/rclC9JhO2ghDb495Ei/3FO5O9jhn8TnKS1iztYMkHPk8OT
	 yGn7B1+L+m/Xlb9hVUJsuFJ9+WHV0zr8V0kPJyQq5wnITt0HIBOfTfBERB1tl6i6/p
	 nK+3PcPmW9cvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7D044052E;
	Tue, 22 Dec 2026 19:29:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B781535E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:29:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 970C960608
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:29:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwX6NOCoIEQ2 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:29:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65370605DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SxV/1Zby
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com
 [IPv6:2607:f8b0:4864:20::729])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65370605DA
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:29:16 +0000 (UTC)
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-94b098d8ce5so81029285a.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797967756; x=1798572556; darn=lists.osuosl.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
 b=SxV/1ZbyOW3fBpfHFLDHmmCaKyt/AGCANK/jzkmop/arWQcaBrjZhI0w2vBp2yEg44
 YdAhqoYXJk9S49LlG+8G2MblCDS2D6vU8BxtrJ9bXAfjVR3dusSM5ttJS9zzNB3hAjwq
 ZXfr/warcyG5hRc7iWF12/aN0tDT6sLDOK7ku3N+QBJ9LTbgJWbb7BuzUq6Bbhf5C8Sa
 /hJaFxYtQjQggv3tLVrIAuq5R2ZMlU5oZ2pHceG067mLj4H29nrxpEuLZq8XzUlnOX3F
 irblt/9DXetDE5k+Z5rvR3bV7E+rA5/NGJHM9zkY1ODuBT+lSJBqO5vHFHDYx+0C+mAc
 AEBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797967756; x=1798572556;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wb7jDgSEo5HRDhL+T3Pqf/njjfWEKKyNW+3iDnj+PPc=;
 b=K/99s6B+F7JpDLV8hy9ijrqEtnonpcgKK2cpVsYDHaXXooYy43FbXuFunz2h+/UiqU
 ptge+uqvQUZ5BMFB4NCBhf7+oXaC9bxX5dr4L/aqQl7LxenH/SUNYd9YUUSH2vT/mLFD
 p2uFOw+hgk5sTGNIlWZl9QSJGA4MkZpbnKi4UGuGo3q5by/d+JbwMgcrcNlCCnDShHRp
 WAJnm8OGUdtkodmVquy7WZm5gjdGlzdUOkSH1Qq4xNR3xL1Dx+H6Sl2RADeBuTw3x7sO
 ik2xWdTEDNMgohGEtKL4agqiaTFHiV2JfJpevrkvnXlXPvLv70N+vkyUEClUX3cR2N19
 fE9w==
X-Forwarded-Encrypted: i=1;
 AL+hErF45pI7BaxjO3qaOYjIkSP3W7xn3XKgEoxJbjeaSqh++tNEAPU2TsiAEIgYMMBcJD5u5mbvf/4nAMojHXo1KiM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFsd0a+kuFkvbcUh0qBlEGVknQK2ZSR4vBSsAuWwXSxHYnI4HZ5
 0ww3Em+9CxrUiZSj3Uup6GIZg9r2HFoB1iZFAgaQV7m1v/nJF2Pvn0Xm
X-Gm-Gg: AZFdTZc8zp6rKZlNI8r/++mkqWxYEMNHeeZnKy0lsskZHa5YMwdbbvr/nctAyP5c4UV
 cNjzJi6oL7WlXBvVN98RLdvzwfOCYc8wbVJCiIhqWUrFV3hvU4kkOq1C8R/wLt7XFYFXKxcxJJ7
 xY49omV5kbQArTlhxZb2P4HJ733sJF25Fi4QjY9IUUek0GaRm+H5Sdr4EgpvaObQNgwoo6hiTVe
 +Jnxf8al0gKoPCvy7VYl+9uOeShQvnNOaP6JYRls8XEi7QB5uQl7mj855oz1ZxgHJVYgfIVBjk0
 arfvFicCIFNMxrb3k9ex5ML3nOt75ItkYXfzOG+Sg9+OnB9UoZuKeVebgLMfs7u/K6/tCQElTcb
 CyQ+MyaHoWFzx/55V/eF6VS+S9OxLvE78SpN0aTsNc1atSMDtce0IqAi+iyFC3T0K7fDBEd/+q8
 14Cgua7y55/78o3z1AQF9zPPey8RbVm/vp7RbbMJhuhXlWMJDUNn/jSscnW4Sq9QiK4mhqrSGhq
 AnHXn13P6d5l2xTnT3293/iKvAoyeAzG2+LX5ZPb4jpTwMStZ9aD5FS3EbPBgoIg7GcGfapcZgu
 FbZm1/EJgb/tMCjaMKyxTqIF/ZcA/kf/tFLn
X-Received: by 2002:a05:620a:280d:b0:953:72f6:2be1 with SMTP id
 af79cd13be357-9562d93af82mr600679985a.42.1797967755561; 
 Tue, 22 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95316516c2dsm698603385a.10.2026.12.22.11.29.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 11:29:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:29:14 -0500
Message-Id: <DNRIDJI4E1NJ.26D6SQ2JYT8F0@gmail.com>
Subject: Re: [PATCH iwl-next v2 06/14] idpf: psp: add support for psp
 capabilities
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
 <20261216102331.1525250-7-stani@google.com>
In-Reply-To: <20261216102331.1525250-7-stani@google.com>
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
> Add support for negotiating the PSP capabilities:
> - Introduce VIRTCHNL2_OP_PSP_GET_CAPS (565), enum virtchnl2_psp_caps
>   and struct virtchnl2_psp_get_caps (64 bytes, sent from the stack).
> - Introduce the common PSP key definitions:
>   enum virtchnl2_psp_key_type, VIRTCHNL2_PSP_KEY_SIZE_V0/V1,
>   enum virtchnl2_psp_domain_type and struct virtchnl2_psp_key_domain.
> - Implement idpf_send_get_psp_caps(), which requests all PSP
>   capabilities, and call it from idpf_psp_negotiate_caps(). PSP stays
>   disabled unless PSP version 0 keys are granted. The granted
>   capabilities are stored in adapter->psp.psp_caps.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 15 ++++-
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  3 +
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 66 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 62 +++++++++++++++++
>  5 files changed, 147 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 8d371a3a446a..1164698a7060 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -18,8 +18,9 @@
>  static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
>  {
>  	struct virtchnl2_crypto_get_caps crypto_caps =3D { };
> +	struct virtchnl2_psp_get_caps psp_caps =3D { };
>  	struct device *dev =3D &adapter->pdev->dev;
> -	u32 sadb_entries;
> +	u32 caps, sadb_entries;
>  	int err;
> =20
>  	err =3D idpf_send_get_crypto_caps(adapter, &crypto_caps);
> @@ -51,6 +52,18 @@ static int idpf_psp_negotiate_caps(struct idpf_adapter=
 *adapter)
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	err =3D idpf_send_get_psp_caps(adapter, &psp_caps);
> +	if (err)
> +		return err;
> +
> +	/* The driver only allocates and inserts PSP version 0 keys */
> +	caps =3D le32_to_cpu(psp_caps.psp_caps);
> +	if (!(caps & VIRTCHNL2_CAP_PSP_PROTO_V0)) {
> +		dev_notice(dev, "PSP version 0 keys not granted by CP\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	adapter->psp.psp_caps =3D caps;
>  	adapter->psp.sadb_entries =3D sadb_entries;
>  	adapter->psp.saidx_width =3D crypto_caps.saidx_width;
> =20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 3a9e40284106..0829d0bbd92b 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> @@ -17,6 +17,8 @@
>   *	     idpf_is_psp_ena()
>   * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
>   * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
> + * @psp_caps: PSP capabilities granted by VIRTCHNL2_OP_PSP_GET_CAPS, see
> + *	      enum virtchnl2_psp_caps
>   * @psp_dev: the PSP device, see idpf_psp_register()
>   * @caps: capabilities of @psp_dev
>   */
> @@ -24,6 +26,7 @@ struct idpf_adapter_psp {
>  	bool enabled;
>  	u32 sadb_entries;
>  	u8 saidx_width;
> +	u32 psp_caps;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> index 65f7a9f63f90..ba114324d818 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -69,3 +69,69 @@ int idpf_send_get_crypto_caps(struct idpf_adapter *ada=
pter,
>  	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
>  	return err;
>  }
> +
> +/**
> + * idpf_print_psp_caps - Print values inside virtchnl2_psp_get_caps
> + * @adapter: Driver specific private structure
> + * @caps: Pointer to virtchnl2_psp_get_caps structure
> + */
> +static void idpf_print_psp_caps(struct idpf_adapter *adapter,
> +				const struct virtchnl2_psp_get_caps *caps)
> +{
> +	u32 psp_caps =3D le32_to_cpu(caps->psp_caps);
> +
> +	dev_dbg(&adapter->pdev->dev,
> +		"virtchnl2_psp_get_caps: psp_caps=3D0x%08x (PROTO_V0=3D%u, PROTO_V1=3D=
%u, REQUEST_ROTATION=3D%u, DOMAIN=3D%u)\n",
> +		psp_caps,
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V0),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_PROTO_V1),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_REQUEST_ROTATION),
> +		!!(psp_caps & VIRTCHNL2_CAP_PSP_DOMAIN));
> +}
> +
> +/**
> + * idpf_send_get_psp_caps - Send VIRTCHNL2_OP_PSP_GET_CAPS request to CP
> + * @adapter: Driver specific private structure
> + * @caps: Output buffer for virtchnl2_psp_get_caps
> + *
> + * Request all PSP capabilities, PSP capabilities that are not requested=
 are
> + * not available.
> + *
> + * Return: 0 on success, negative on failure.
> + */
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps)
> +{
> +	struct libie_ctlq_xn_send_params xn_params =3D {
> +		.chnl_opcode	=3D VIRTCHNL2_OP_PSP_GET_CAPS,
> +		.timeout_ms	=3D IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
> +	};
> +	struct virtchnl2_psp_get_caps send_caps =3D {
> +		.psp_caps =3D cpu_to_le32(VIRTCHNL2_CAP_PSP_PROTO_V0 |
> +					VIRTCHNL2_CAP_PSP_PROTO_V1 |
> +					VIRTCHNL2_CAP_PSP_REQUEST_ROTATION |
> +					VIRTCHNL2_CAP_PSP_DOMAIN),
> +	};
> +	int err;
> +
> +	err =3D idpf_send_mb_msg_stack(adapter, &xn_params, &send_caps);
> +	if (err) {
> +		dev_err(&adapter->pdev->dev, "Failed to get PSP caps: %d\n",
> +			err);
> +		return err;
> +	}
> +
> +	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
> +		dev_err(&adapter->pdev->dev, "Invalid PSP caps reply size: %zu\n",
> +			xn_params.recv_mem.iov_len);
> +		err =3D -EIO;
> +		goto release_rx;
> +	}
> +
> +	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
> +	idpf_print_psp_caps(adapter, caps);
> +
> +release_rx:
> +	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
> +	return err;
> +}
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> index cf82ac9182ef..b1c64575b417 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
> @@ -9,5 +9,7 @@
> =20
>  int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
>  			      struct virtchnl2_crypto_get_caps *caps);
> +int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
> +			   struct virtchnl2_psp_get_caps *caps);
> =20
>  #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
> diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/inte=
l/virtchnl2.h
> index 9df7e417e2ce..98f6795ae534 100644
> --- a/include/linux/net/intel/virtchnl2.h
> +++ b/include/linux/net/intel/virtchnl2.h
> @@ -86,6 +86,7 @@ enum virtchnl2_op {
>  	VIRTCHNL2_OP_DEL_FLOW_RULE			=3D 553,
>  	/* Crypto/PSP opcodes */
>  	VIRTCHNL2_OP_CRYPTO_GET_CAPS			=3D 564,
> +	VIRTCHNL2_OP_PSP_GET_CAPS			=3D 565,
>  };
> =20
>  /**
> @@ -1845,4 +1846,65 @@ struct virtchnl2_crypto_get_caps {
>  };
>  VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
> =20
> +/* PSP capability flags */
> +enum virtchnl2_psp_caps {
> +	/* PSP capability 0 is reserved */
> +	VIRTCHNL2_CAP_PSP_PROTO_V0			=3D BIT(1),
> +	VIRTCHNL2_CAP_PSP_PROTO_V1			=3D BIT(2),
> +	VIRTCHNL2_CAP_PSP_REQUEST_ROTATION		=3D BIT(3),
> +	/* If not granted, the domain field of PSP requests is ignored */
> +	VIRTCHNL2_CAP_PSP_DOMAIN			=3D BIT(4),
> +};
> +
> +/**
> + * struct virtchnl2_psp_get_caps - PSP global capabilities
> + * @psp_caps: See enum virtchnl2_psp_caps
> + * @padding: Padding to 64 bytes
> + *
> + * Request and response of VIRTCHNL2_OP_PSP_GET_CAPS. PSP capabilities a=
re set
> + * per function: a capability that is not requested is not available.
> + */
> +struct virtchnl2_psp_get_caps {
> +	__le32 psp_caps;
> +	u8 padding[60];
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(64, virtchnl2_psp_get_caps);
> +
> +enum virtchnl2_psp_key_type {
> +	VIRTCHNL2_PSP_KEY_TYPE_V0			=3D 1,
> +	VIRTCHNL2_PSP_KEY_TYPE_V1			=3D 2,
> +};
> +
> +#define VIRTCHNL2_PSP_KEY_SIZE_V0			16
> +#define VIRTCHNL2_PSP_KEY_SIZE_V1			32
> +
> +/* PSP key domain types. Types VIRTCHNL2_PSP_DOMAIN_RESERVED_START to
> + * VIRTCHNL2_PSP_DOMAIN_RESERVED_END are reserved for future versions of=
 the
> + * API.
> + */
> +enum virtchnl2_psp_domain_type {
> +	VIRTCHNL2_PSP_DOMAIN_NONE			=3D 0,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_START		=3D 1,
> +	VIRTCHNL2_PSP_DOMAIN_RESERVED_END		=3D 0x7fff,
> +	/* 0x8000 to 0xFFFF are reserved */
> +};
> +
> +/**
> + * struct virtchnl2_psp_key_domain - PSP key domain
> + * @type: See enum virtchnl2_psp_domain_type
> + * @pad: Reserved/padding
> + * @value: Security context used as part of the PSP SPI binding, must be=
 0
> + *	   if @type is VIRTCHNL2_PSP_DOMAIN_NONE
> + *
> + * Key domains prevent steering attacks: PSP does not authenticate the I=
P
> + * header, so a compromised VM changing the destination IP address must =
not
> + * be able to decrypt the packets of another VM on the same host.
> + */
> +struct virtchnl2_psp_key_domain {
> +	__le16 type;
> +	u8 pad[6];
> +	__le64 value;
> +};
> +VIRTCHNL2_CHECK_STRUCT_LEN(16, virtchnl2_psp_key_domain);
> +
>  #endif /* _VIRTCHNL_2_H_ */

