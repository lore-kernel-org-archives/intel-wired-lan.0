Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3amVE6S5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxURYmpH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95AC160A45;
	Tue, 22 Dec 2026 21:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mb7JdYOJ0mNX; Tue, 22 Dec 2026 21:21:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA7306071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797974470;
	b=V0yo7pHhtm3oFTph2uU9mVWmIuXoIJHVeRvVcjOkihnHobRb5wKgZOe10aeZizlPbzk9
	 wpSGEIJTnpWGl5jbqeoYml0QH6N6m5xkhYhKDOCjIBF2zNI8TXMZzXxzoqqbBcHdc/S2j
	 CFVHWHZT89QVtyYEDTZyHDxZqpiN8demuD7THosa0P/xy4HC42LDgwTVevjDH0GXkIC6I
	 olnV1oo4AiJLoZ3XIJHE6E/kztcrZCbNwfu9j3V87frgiKYGbXk7GPSHOruHK+fpMy01A
	 rh85Kge6sHkWu4BowU/MXxHIjengnjFuh5u4BgiIZ7nPYannD4xKL+0r1Pa0NDyr+VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797974470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
	b=H8yS0ntlONhCB+6IlIzDX6+cCC9H0qgq0MU32aBgLc1/9QQc4Sc4XIRAIJb5qWngcsb5
	 O/++6aP4aeq8xTUDG5Q9JRRuSEVr2mmttSnWFLQGjx2SFTL60vx5wMpe23xNSQvWEPiWR
	 5GtELNP4cWGLkiRfGvxr9Cz53xBHkhY6N3FalKvjMemHGHgGnvKtmHMPbt0uHH3n5BwrM
	 iqpryiqHSEQbXytZQ3bLVVKiLH4WwTdRRWfe/oWjvnmvNjG0azRVXpunvufVFbohRYugz
	 FC/KmrpCF+MD9dsXrWFkXQn0xw1suskh9KXN/LoQbdXGy5vIkSTC2GGYyhO/WDv9iaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797974470;
	bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3amVE6S5+/AcyUC4Cwj7mN9HAp47JeIZ4poRIbQWyB9n5VZzz0CVaENNn+/b3mpeG
	 4mTYvV42xP0tTnJwDtse99XaS8dR6+I8n+SpOj0C0TPX1Tb4taGnzloQkI9JyqVvv6
	 OAg3tVkEP6JAZbvtJiWynt5pSAwvvA95s8iqqAPX6G0ROMLu+XHwq6qlaHsSYU7G/a
	 mbyba+mCRiRe9ET+f79Gn8D7hJd64ViOyJcX3BU6juwsba8Ma0vDr98DelZCYS1Pfz
	 i2P03oVbVgPZQWj7tqe5lUgmEMEK7Vm0zafCwMqYMl5ah+kE8NXzmx1HljnarvrImz
	 G+J2nyQ/4ZTvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA7306071F;
	Tue, 22 Dec 2026 21:21:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C9BC1105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:21:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AFD9040705
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:21:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vqkEH8Hag-VI for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFEDF406FB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xxURYmpH
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFEDF406FB
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:21:08 +0000 (UTC)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-9243e459b1aso19803816d6.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797974467; x=1798579267; darn=lists.osuosl.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
 b=xxURYmpHsyFoSOsg9dliNSM8kZwxiPEFN7V4EfceLSPiSVMLq2z9pFl9szpokJz92v
 YezYQWTV+UDFxpchCfJ/o9NQW/jdoTRQb64Rz2k1sJCKhjvBtZrjXWMfUQXwoUKRSsBV
 UHn60NYX9erhdSU2yGVnLjHPuaTBl0WucInq+H+axOdNjXG0YkgN5zsaWa585lM+0SZx
 kKPq1JT2i/CQ+E69aGaKJ7B9nBwk8DE/IiVUbw19zZocN4GvoTPhv5ljcVEQsVrxT/BP
 e2cSI3pjO3+6dUz7MZ39h9MrIm6PJ5mJTggFwg97U1gmrbzv15mNe/6TS5giL1YmvKgH
 SeOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974467; x=1798579267;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
 b=DoU6YN3d61HSpqWPXxuFVqsYg5p3dD8qpg2CjT8gRxxZFcMH9LUUECsRh0wSI8N4Lg
 uCPLpRI1WOcb785sqvY8hQORbjxaqgl3miObwcLhWLeP3LJHBMLMNZg5mkcM7q0W+jNe
 Z1ZRIXO5eNx9jLeGXNuR367hux/xfogofLtmtqGNeVWaDaSMEc2gwf72uc4CZZg04QDn
 4s1xg7mHo+TSBKwDb6nbJJBArzZMDu2uLPlx8v99FQKEHSJhopoRe0vHDuC/krmT1cbD
 pMbqOefX5xCE8gbV8qF0nbzDfGGV/3UxLFUWEgDU5X0//eD3nDTME7Q+9B/KnUun7xYd
 OUCg==
X-Forwarded-Encrypted: i=1;
 AL+hErFuFJ5nkfiQJFoowQ9LMzpGoJg4dUkxlcz2TEKOgRBKXB2l4ToHTdxpGO1iI2nQHPEQfyO11/AqpBrYSW4Trvg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uELwiE4WxP//oKJRI9dXBnGA3MhTVzYG8gB/gQJgYWAvjYl+2vc
 60xQLFDoxH2sp9T56uq+POQlM0r0ntvW1aa33t5s+MfX9prvSVCDDhKK
X-Gm-Gg: AZFdTZfVFrbRulxuHGkBqbt13YHi8w9blgxFmCIHJo5wwA+BBLpwYIotLzKNMZxGka5
 7iZ669aC+RxcJis+7n4x2dQwK6eVZ4v9MeICIm3B7G69hVekFJXCZKCrj1wpXCgJDRYLTMg8XUN
 7PBSmLEQZW8Lgm7s4VSbK/9BqwwyQw2wjeQF1oANFzxT+goRkvReIJN6oOX8IEEREogyeeArfAd
 +8T83mdXgf8pyAzHqk7RKfiUx1NSVX5z5riKp3mO5HgKpdJEqUqeMjpa2SDAu05DJ6oeb8su4k1
 bMdx/nbG1GMuybeQUpi77+s5faqwVY4IXJg0LVr1e8042lK7yKgYzQOGSbqSce0xH82eWlbPe6p
 fa0s55vbfgAZQCwxQy11NqCwVKo7kOmAx30I/7i87aqR1WOlY1i+6J3gHYFR0qugIPmK9s+mzMu
 kHG2aMDyULOoeA/5UvM21jTnKbzoGFzZgbdWQdJ1vKj4qQFmcB/V1vsT0R5r0jhYzsG4ecUaBVs
 I5/oKrytSBHV0BQZCpjDboAecXYCN+fUZDJJhlRTtc1fHkgwTCoPOpcu92woWpaf5Ml11Vk7CB/
 xSL1LIkT8oItyOchVmfRQ7jXr3EDVF2hjzwc
X-Received: by 2002:a05:6214:509b:b0:924:96fc:b148 with SMTP id
 6a1803df08f44-9249d048c6dmr80774836d6.29.1797974467091; 
 Tue, 22 Dec 2026 13:21:07 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92478e771dbsm85426626d6.14.2026.12.22.13.21.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:21:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:21:05 -0500
Message-Id: <DNRKR6RLQVSH.KNPWAUBROKCG@gmail.com>
Subject: Re: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key
 deletion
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
 <20261216102331.1525250-12-stani@google.com>
In-Reply-To: <20261216102331.1525250-12-stani@google.com>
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
> Add support for deleting TX keys from the SADB:
> - Introduce VIRTCHNL2_OP_PSP_DELETE_KEYS (562) and
>   struct virtchnl2_psp_delete_keys_request/_response.
> - Add the delete queue, filled by idpf_psp_queue_delete(): a list of
>   the TX keys whose SA index (hw_idx) must be deleted, which holds a
>   reference on them. No deletion is queued during a reset or remove,
>   as the SADB is flushed then.
> - Implement idpf_send_delete_psp_keys(), which deletes up to
>   IDPF_PSP_DELETE_KEYS_MAX (1018) SA indexes per request:
>   - the SA indexes of a request the CP failed, e.g. because of an
>     invalid SA index, are retried once each on their own;
>   - only the num_sa_indexes_deleted SA indexes of the reply are
>     removed, the others are counted as lost;
>   - a request that timed out is not sent again, as the CP may have
>     processed it: its SA indexes are counted as lost. A late reply,
>     passed by libie to idpf_recv_event_msg(), moves the deleted ones
>     to removed, at most the SA indexes counted as lost. A late reply
>     received while a request is in flight may be the reply of that
>     request once it timed out: the SA indexes beyond the ones counted
>     as lost are held back, and counted once the request settled if it
>     timed out. The counters are reset under del_lock, as the mailbox
>     task runs during the core init;
>   - a request that couldn't be sent is queued again.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  44 ++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |   3 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  30 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 240 +++++++++++++++++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |  17 ++
>  include/linux/net/intel/virtchnl2.h           |  30 +++
>  7 files changed, 364 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def=
.h
