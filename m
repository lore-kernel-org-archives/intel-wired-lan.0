Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71021606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Rs+s+DXk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1cl4UV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A13D6070D;
	Tue, 22 Dec 2026 21:03:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IccT2efjJ3lX; Tue, 22 Dec 2026 21:03:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 691AD6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797973425;
	b=XVBuyKi1S/w+GAaSb0oNIUZxTtcDEQ59QIUMF9/Dq2QaTayuu3alFyEqGl2+vz2+sEyS
	 nkGrGChCa6PYtFz6YqmpJe8CTZOqHdJCEW5Nf5qzlrvpePhESiX2XV1k3ABHFrEaqs1+e
	 pr8ltTTiSrx5WuuMX1KOpINW8QzbrvjNtkup9eYcM8cBuUN3lcHvlHOJGn6sd0x2BwA7/
	 bKsUeveGIBHde2UWzd5ttEI9bGUGm5vX0aORo8IX2X+i4zy5KrWF3gu5HMmL7hUSveprz
	 lBMT/AFpCLrKwntwV1qIUpOSTKac5bxR2/gKKjAHg4TY2tMeR5Vlzw3u25CGx3c4f3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
	b=da2BrLANmH25YnoNoeMwCJ8v11VqFuBZIZ2E7bj7MgkeTRtG4kdsfbbunyYtjJx1dQec
	 wcb0TPYZptIFqpslTC7wDaZYBdBCH2DAZpmjI4+phbL3yhlI5nt7w1Pzdfz0ONeOPBm9D
	 zHNpH2obLzOHflOjuQ78CX5XFjkwJGIWKv8CMCmmrFzQjFp1kh5lgcRxI5E1Mjd7HY+26
	 lD+BtB7vtl2hRYGtgny/2DnxP53JM5LFWg+RgzAuClcb7yrb7ev9xlOLdyxgL9sBgPVR6
	 hQLmHMOzHjJxwcZCDsMe+kEWuCBWE/pfnMywn4J3JFg2wxYESQ7vjH5UKo7JSJ/CgBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cH1cl4UV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797973425;
	bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rs+s+DXkeNyjh/+65ywNo3uVcc1MFJyO3ICeicM730PoYzuqIbA+UCkbTyJdSP6Td
	 OZew/7BX1vOTEs/gm1CFzd2sQpgtj1zNrTbz+ZyZqNW5ZudqaDoCIbirEj7wijXx76
	 pdMb5mG0ZfU+/eWfWGNpmmJJY+jJY3ICOiCGocYtOX05vv4rJTa1zJ0fcb6fOlzBV+
	 U1QggzdNmwqY96lqNPmlz1aBX36bLgLesILSEMOZy8udZ5EtGXjypThplu880ufOJY
	 XOhhvOnt8sUFYQq584fRs1hhIr9YiAO/zhO1L9JMjqPJSmcidwhPt58ExG/s7Bky29
	 eW5/nXjl2irIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 691AD6078F;
	Tue, 22 Dec 2026 21:03:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA78175
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:03:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA54F6078F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3vW-Rfx_GDLv for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:03:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70C056070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::836"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::836; helo=mail-qt1-x836.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cH1cl4UV
Received: from mail-qt1-x836.google.com (mail-qt1-x836.google.com
 [IPv6:2607:f8b0:4864:20::836])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70C056070D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:03:41 +0000 (UTC)
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-55e6cf94434so12923631cf.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797973421; x=1798578221; darn=lists.osuosl.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
 b=cH1cl4UVh9MNyjR1Y3zMLW+SBkGDm49iZ9fgrfP4QxR/rs3VotwsLhV2+bu1iBVIMZ
 FJ7vQTChC7uD7YosEPAGe4/whJ41G9ct7I9+AHUsuJ/kRXuaiAS2RCcL245MaeBlgrWD
 Vph0qLssEV+ADGYY6QPYHCIjLK6SMn/LIlkUW3Qwj/HVWEJgrns+XiifjBQRYoPU8qLA
 lcO9F6avn0/RjEU5bBtn/G8q8NyQ0xumMbbzf0ds/4oHi4kPOx1y+hYZPeBCX8w32ao+
 wLNx6yjpQ2YUjnbAK6dUd2MNGdWSINQSKNzqsmsenGAY85Jc+Pn8UClr4EPcxBnXFwBy
 EfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797973421; x=1798578221;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
 b=TtIp/F9fJgH0i7k3Rne66bjeeLq/anEvnOIDqPuGsLuEb44wfLNWOGVyhwoS7gR9zB
 7ZKie2NrXDCSUjeIgMCB1SI14MvhUVsTQoMOHqcPwaEhwF023xwn6vgRbaTEhf/o353T
 +2O5UESIavtNJC3fMqqxpL/f53Jsv+yQE7UKai3zXdRKouCoORTsFoEf0JsdtPb0Zof4
 bOBQlSNns9Auti24WJEa+AjZBXyaEgQJYbKBOfkBBQ6UBZliZIZ4yovvUuWTEa6AIWPV
 dO0IOtz1WHI1FJ5fMtxeElMZaWhq/GYFFN38KvGaf+CAG3iMMYxu4GiUTWJJ24HmJu/o
 sfFA==
X-Forwarded-Encrypted: i=1;
 AL+hErHw3moHB2oK4dcu5TF3y8YWSVl6u/9IN03zGyWf7c8fXuJ+zRKtj1uKUzWbsG3nvWtxnvpZytwG94D1y/LqRew=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGR8b+LnmGzSkWx2t9NrbP0aQ+b3gI3EqyqE00p9R/Yo0Nnp/TM
 nVZNH6qsZEQNwyAlsyjF95xXcpUD7xGzWRHchNvpfSEsbAlldLjLQ+8C
X-Gm-Gg: AZFdTZeIWJFNCxh1VAnqWrTH3eUazWvAdSCdSALP92trAHg0cl4Sn+J8b8USEmwXGR+
 WImClVsTDtx7HIoBbA8K5P9nFwhwseHcCSIy9ptQnCDXl7dcJatR5AVC96k4fXDy2eMCDdZRoKN
 CrhDyJT/hy8S7MYWPHUgJitnxte6xGeYgStS9+YJBK4wj3rmmrd4vAO8sOV49WVKDseHvi/qlMp
 Dhnj8mHq0ed3BBPJDoO5Lk5tPgGhIarLVYHy8PjuoH2p2Of7shabzdknu2NWnwsarvygK9gxvZF
 HDGDVF3/kf0buq1lvbKmRbY1cVkNfpjWrKatx6/6A8sSqaZMlV9EqgGNmS098MQp+rDg71yKSV8
 FS+rgQEx6DpoghcK5AGtPI0Y4sJb4ZaXIbtZS+gp2llMGuB6OnxcVx1dCthLZTyYMg25iNYQbhj
 vUoClhgIys74JU7WlJcZtiFUTLoJotZ1eyZHsYzsiqP7oVQ6OQwSpcypIk+Mv5VTfudziHItjqG
 qdLhtt9tktsYGnY70pUN8uCRPks52Q/pYKNGVsHcl9F7Ad7JCxlyepAdhcOaW48HpteMJesUOVL
 acaBDhG/8OMQN9MpdnmU+4oATK5RQNFnlv2lqg==
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id
 d75a77b69052e-5608f4c3932mr66143871cf.33.1797973420693; 
 Tue, 22 Dec 2026 13:03:40 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm100060011cf.2.2026.12.22.13.03.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:03:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:03:38 -0500
Message-Id: <DNRKDTO717TB.2VPZERWSJWF7M@gmail.com>
Subject: Re: [PATCH iwl-next v2 09/14] idpf: psp: add support for psp
 statistics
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
 <20261216102331.1525250-10-stani@google.com>
In-Reply-To: <20261216102331.1525250-10-stani@google.com>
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
> Add support for the PSP device statistics:
> - Introduce VIRTCHNL2_OP_GET_PSP_STATS (566),
>   enum virtchnl2_psp_stats_type,
>   struct virtchnl2_psp_stats_request,
>   struct virtchnl2_psp_global_stats_response,
>   struct virtchnl2_psp_common_stats and
>   struct virtchnl2_psp_addon_stats.
> - Implement idpf_send_get_psp_stats(): only the requested stat groups
>   present in the reply are reported as supported.
> - Implement the get_stats PSP device op. The last statistics read are
>   kept in adapter->psp.stats and reported when they can't be read,
>   e.g. during a reset. They are cleared when PSP is negotiated again:
>   the next PSP device doesn't report the ones of the previous one. The
>   two stat groups are supported independently of each other. The CP
>   only reports device-wide counters: they cover the PSP packets of the
>   whole device, not only the ones of this function.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 58 ++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 14 ++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 52 +++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 75 +++++++++++++++++++
>  5 files changed, 201 insertions(+)
