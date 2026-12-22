Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397B6606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2WPOX3hN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8psLwYX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 115DE4067A;
	Tue, 22 Dec 2026 19:12:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7LtOIEVaBJcT; Tue, 22 Dec 2026 19:12:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 86984405CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797966750;
	b=FIe7uUMr8wlhGyJSJh860QkLVe5lbG88zqQWfE46x1/GGGsOQD8EpoyLCUNEoY8A05K9
	 XImOKsXGCzm6UqshpiHctvtbRQQ82i44iQ+zqCHj3N9BhHPk6+vr1ErqxPk2rJx3vzw/a
	 9S4C8CCtxwT3vE4WxtUzIRB8KZUUCKOoXp609MeX3P5llDtl85BfddK67Y7/3gN9IlUWV
	 w2ksCVDEXc4KjImtyj1GLZXtFNXgCHiu/AzFcJTWXiUYyAvB8p2m2s2aRzmZgJNTwJde4
	 SV03W6+ZjnxU0pBimKPoGFiE/Ue27oSiMluyV9DmBOjvyhW0B4v4+aPCYI1il039KSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
	b=BgV6XS60/QdP9Q8HZkxHn0L2sRXEL0SVadCAY2FGIZTyepX0W54aXXRWlAHJwJX98fas
	 DpySzcN9lZHPnVY+nn7isaIO06+GIFvM0Xib0XOez1wzCl9ioHHVlXtylYHdB40lnb46t
	 Hs2ovjy2mguBq2BXOdPa37tqCcr1DNbP/J4D7chsnEQxIOSKCJkZjSp62NGCiX2AK1Q8P
	 1Ojj6Mg5doOl8qV9qwWcsa3CWJbrIXrbLD8R17axSH/pHJxJy58Ar8DewXMvF3Fhj1n+Y
	 c1RVoZwi82xLRXnWnNl5z9IxcaJhSlCi9JhraCnl9l7gX0YSXladc08vVmRFiUaunkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8psLwYX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797966750;
	bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2WPOX3hN77ydmlEkRUWOZmUO5/+S7PJGV4J/bV1o0CctAXRHm1l2gPJ8sMBeH4b0g
	 tUcVSXrYoktnhFiZLA9Re4l0aEjgY/IdzBTfdMHFQVMIahopgp1hD++7Hmen0SAJWj
	 wk1qy1ve0KlMoHEm4qVpZCaxlfC8656RTTXpZTBfdft/MQWHrjpiU0OCP+J/e/Mny+
	 UJby6Y2o3ZL2qRRPGFEFCh8PTO3Nc1KxqPoAigmSUMDbNc+fMpQOQC9FeW6eip6snY
	 2OwcM7TckhIQMEt2JD2C6KlTxLAtG/W4BpkCDFygoAC3zr90XU9DfnIj2uw/caUlR6
	 w62B9zwfnboRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86984405CF;
	Tue, 22 Dec 2026 19:12:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 017A0105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:12:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DF9FB405CF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:12:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ukLHYCj1LhIY for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 031A5405B7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=N8psLwYX
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com
 [IPv6:2607:f8b0:4864:20::72a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 031A5405B7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:12:27 +0000 (UTC)
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-94c3441515fso122379485a.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797966747; x=1798571547; darn=lists.osuosl.org;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
 b=N8psLwYXHDinFnNmMHR+dHLvJO2prBnw0F9eBOXHuZIls3vfq4qF1PmjTs82fO2EqM
 ujRrBQGvM8yzbxCFyT1jXYDAlS9w7uxSwTkxrDZ2bXZyMTcDrtTZ2CP2E8MMiGpPaZ+C
 /YpQooQQfmhFfbVXZ36FGn7oheIgBjQp7buCypEqAnBmxVKXEqaciKZRi1owAU/h6yRu
 CdKYqt8UWtd6/MAbCWRwuw4R1X4+yU8kFHEi9LoUfnl+hSJeZUxW7KS61uKrMQb1Z8IQ
 zDLl/HkKhaqeRgYJSINJ5JxJxqb+8trtdEny4UDrabwhcFAl8DUR+rL4u3rWRoqEo/Wz
 s7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797966747; x=1798571547;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
 b=KA32rtzpcoV/OdSOSn2OUxQE2fA2rQFlVbLqpTBcp7EMOKO4kDLJUd05xLaZujEPGQ
 Z9CDgZ9L5TsgAJowyHgfK2gFvKbUDBDJRA11Lf1Mt1dWLYqKRVKBPUWf00ZycJnJgneQ
 JP0Z5ZrEGFzAfScq0YK1+L+nWUh2MDLTFCeCbjnERJaCya5M2JRMdAKDuhHvBzO8SEh/
 hDLZ3VjOFhn6qi3hsciCqOIgFwlAqlU+Osk6M9lwqr75GXd598lnsBkvu94E690/gwov
 3hv0zv20G3VFD6GB1aoXoLO7ui05rmuNQmhs9oc4JhA/D3GTYH7CIdNi8neQQ7HAdVol
 v5lw==
X-Forwarded-Encrypted: i=1;
 AL+hErGBmlffFb/HxTYupQ5/at6Wpx5DaFyPbOSSwQzZ1MftDXAbRKwY/oz5ln+cW8TIh61RZyFFuw50JCzbFiwi88g=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFyLEDp+Q/vlFLLoXZqEF5v+ihYRGo0X/VaPI3yS6E5AhtgLT1c
 mhmEhk6F80n9WA8wtebFbsc1jfuGcupd6WBzIBjS2MVCm2ThoWYozi8S
X-Gm-Gg: AZFdTZdj0zEPCLxrYpcMFdOjWmZn8lrzgXTFMQssSF7v+aLXGtqxoT28FCJb+KQ4QcJ
 abETdHtbvetJ/gXGW+C7MViSuGH/eifZzG1LGpZy09wnrhBby8VWIDL0IWltMsrRE9FCP4HQ/Tc
 i6CLTYOxDt4/Kni4YHzDx7EfDRUvVOX1NqDBgxpouTvyaXJf+S3gQaQWgwEC0Af6M4oD4f/5J+j
 dS0WNEXPu5EBFyit03MxdRD4LHALCfhl8ZBhjt0D9lUnekw8Whmq9dKmLh94LTuoM8TnpNbJmcs
 aMy3fldVMCHoqnPMTuYh5l382Vs41a//277d0Vcb26wnjaAdrFKSELokBJYrIspn5JWThoVHr34
 brZSokE0YdKIKvkzO06Fi4MOLN1stKNQ9Dc5a4oy6P+swREv1P2k6Gkb/Pg6b0ZB/RPjkJqK4gw
 +Uv4c3as0gNthd2oyk8wd1YvqlfDRADXHDwq+NcCEG5KAtD+bh063RmabQufHhczRZTTFQ6jZnC
 nUmrIjqe5sANdhEabY2xOn+aDWCYPayXWVHYftljRm/+yRG3xsODIHIxrl7pB3aH4RXJa6056xc
 AcPmYudBja+7uA0n9sihfNiFfiKEHfHw6phg
X-Received: by 2002:a05:620a:458b:b0:94a:ac6:8f1b with SMTP id
 af79cd13be357-9562b842c8fmr575939585a.16.1797966746438; 
 Tue, 22 Dec 2026 11:12:26 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df42d52bsm863667385a.19.2026.12.22.11.12.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 11:12:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:12:24 -0500
Message-Id: <DNRI0NTYO9MT.256ILKFTZZYOH@gmail.com>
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
Subject: Re: [PATCH iwl-next v2 04/14] idpf: psp: add psp offload
 initialization
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-5-stani@google.com>
In-Reply-To: <20261216102331.1525250-5-stani@google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP offload initialization:
> - Introduce VIRTCHNL2_CAP_CRYPTO (bit 26 of the other capabilities)
>   and request it in VIRTCHNL2_OP_GET_CAPS if CONFIG_INET_PSP is
>   enabled.
> - Add struct idpf_adapter_psp to struct idpf_adapter.
> - Implement idpf_psp_init(), called from idpf_vc_core_init() on each
>   core init, including after a hard reset. PSP is enabled if
>   VIRTCHNL2_CAP_CRYPTO was granted, see idpf_is_psp_ena(). A failure
>   disables PSP instead of failing the core init.
> - Add the PSP device ops with idpf_psp_set_config(), and
>   idpf_psp_register()/idpf_psp_unregister(). The PSP device is
>   registered in a later patch, once all mandatory PSP device ops and the
>   datapath are implemented. idpf_psp_set_config() only returns 0: the CP
>   has no command to enable or disable the PSP RX processing, the HW
>   decrypts the PSP packets whatever the configuration, so the RX
>   datapath has to drop them while no PSP version is enabled.
> - Build idpf_psp.c only with CONFIG_INET_PSP, with static inline stubs
>   in idpf_psp.h otherwise.
>

nit: the bulleted list commit messages in this series seem atypical for
kernel commits.

> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/Makefile      |   2 +
>  drivers/net/ethernet/intel/idpf/idpf.h        |  15 +++
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 106 ++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  22 ++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  21 ++++
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   7 ++
>  include/linux/net/intel/virtchnl2.h           |   1 +
>  7 files changed, 174 insertions(+)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h
>
> diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ether=
net/intel/idpf/Makefile
> index 81b27a406747..3162ea913417 100644
> --- a/drivers/net/ethernet/intel/idpf/Makefile
> +++ b/drivers/net/ethernet/intel/idpf/Makefile
> @@ -21,5 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+=3D idpf_singleq_txrx.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_ptp.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_virtchnl_ptp.o
> =20
> +idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o
> +
>  idpf-y				+=3D xdp.o
>  idpf-y				+=3D xsk.o
> diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/etherne=
t/intel/idpf/idpf.h
> index 7978ca56d1d5..772b8696230d 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf.h
> @@ -28,6 +28,7 @@ struct idpf_rss_data;
>  #include <linux/net/intel/virtchnl2.h>
> =20
>  #include "idpf_txrx.h"
> +#include "idpf_psp_def.h"
> =20
>  #define GETMAXVAL(num_bits)		GENMASK((num_bits) - 1, 0)
> =20
> @@ -631,6 +632,7 @@ struct idpf_rdma_irq {
>   * @req_vec_chunks: Requested vector chunk data
>   * @mb_vector: Mailbox vector data
>   * @irq_mb_handler: Handler for hard interrupt for mailbox
> + * @psp: PSP offload state, see idpf_psp_init()
>   * @tx_timeout_count: Number of TX timeouts that have occurred
>   * @avail_queues: Device given queue limits
>   * @vports: Array to store vports created by the driver
> @@ -689,6 +691,7 @@ struct idpf_adapter {
>  	struct idpf_q_vector mb_vector;
>  	irqreturn_t (*irq_mb_handler)(int irq, void *data);
> =20
> +	struct idpf_adapter_psp psp;
>  	u32 tx_timeout_count;
>  	struct idpf_avail_queue_info avail_queues;
>  	struct idpf_vport **vports;
> @@ -767,6 +770,18 @@ static inline bool idpf_is_rdma_cap_ena(struct idpf_=
adapter *adapter)
>  	return idpf_is_cap_ena(adapter, IDPF_OTHER_CAPS, VIRTCHNL2_CAP_RDMA);
>  }
> =20
> +/**
> + * idpf_is_psp_ena - Determine if PSP offload is enabled
> + * @adapter: private data struct
> + *
> + * Return: true if PSP offload was negotiated in the last core init, see
> + * idpf_psp_init(), false otherwise
> + */
> +static inline bool idpf_is_psp_ena(const struct idpf_adapter *adapter)
> +{
> +	return IS_ENABLED(CONFIG_INET_PSP) && READ_ONCE(adapter->psp.enabled);

very optional: all callers of this are in files conditionally compiled
based on CONFIG_INET_PSP, so could maybe move to idpf_psp.h and remove
the first condition.

> +}
