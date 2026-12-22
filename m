Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFBC606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cHM6ZLsK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvtLFoyb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D2C6608D9;
	Tue, 22 Dec 2026 21:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tRPJRd3cbD45; Tue, 22 Dec 2026 21:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29F006078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797974639;
	b=la6oMGUrKz3gr1PvGqSYcKCkygb4TUGhT+ppI9a8cAGixWVVKlKcInnoogQY8HcGyGvI
	 yS2iZywl+gPrQe6/rEgTAtWn90NjRLbnY7HGxzALfS20AH8jYqEX9MEwpsTM50nAl2Vl9
	 hD7N5QUEjD36kFw5/8nptpm//HQu+xG5RugQ7v7V8qAz/VCPekvoEMxJd2pkSicDRNJm6
	 XSTAprjwixo6DMVGh5tG+UyiSfF6f0Ns8nlopt5Dd3cymDw+yKqtbRBl8BRkbj9MDTmcW
	 XRlGCRtkx53hCVp+jn+gmPdqiNtX4soh+KdHB19DLoprK8bAjvLeZNxEiNi9zNx0gDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797974639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
	b=YgP+mWopOmQ0SJvBhb5vXlcN+0+PjdpFBPOMuzfgxrQYT0smH41JOISnl9AP9ROCm/Hw
	 jTCuZz3lfZx4Ycwfwz8lPJ264+oM4wpUi2RNy355ONUFB5fygDu8m80wpGYZvEKZfVJIB
	 aFcrdt1whYa7XJJcn/lW6mn91Sioa5peEPqAKnguMFphTgP2eyL/Qax7S0Rs1hf8P+faW
	 IQLIv9ZW8iQ24PRa5pjSPTTBHCjUjW966+nuRPuPNUoWfDCt56QgDvMXlWNxrTUQ6EI4R
	 jT5nEIavvgN3kPTCtm4qGWvx9rGTSkxua3LwX8+agcfk7MIJRw+HB1auqJLKfOMK+fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797974639;
	bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cHM6ZLsKjB6S6NhKuekJBPrefoZQwMz1m/Ldv8q5tRmnea79SsEWOxxNRb2Kfi6gN
	 3fUyM7blLU3noL2RW1Od5znYX1X+ErmG0x213+EvguU+GHIVu7KCVyJZfySwhiuCIj
	 661ZHNj4v7O9hTH9/30Pn9koSr35zJndgRuck8Gk5TMemya+HuCGABWym7aCqIGbEl
	 zEwEf5E89G1NfYboQ/ZH/tUjp9mS1/Nh2fjrvWWDoE88Bl7FS4QyiTsc5GmRwhOEID
	 i+BQIZYxPd/Ank9YBfbRlYAr5V2b7sx7u86YJM3DZ9VcwbRskQ7r2J7txlyonPKkAV
	 Lugly9dbc3r0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29F006078F;
	Tue, 22 Dec 2026 21:23:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 391EA75
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 29C1380E27
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HABJ8Vx1bz-P for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D3D780E25
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82e; helo=mail-qt1-x82e.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=GvtLFoyb
Received: from mail-qt1-x82e.google.com (mail-qt1-x82e.google.com
 [IPv6:2607:f8b0:4864:20::82e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D3D780E25
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:23:55 +0000 (UTC)
Received: by mail-qt1-x82e.google.com with SMTP id
 d75a77b69052e-560203069c7so11260011cf.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797974634; x=1798579434; darn=lists.osuosl.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
 b=GvtLFoybkQ5VFeeveuWtM5kSkaU48xs32ddF3xpIJ7rx5v+KcvVXA/f53/QNq8kvnp
 Wr6qbAmiP4rFFO0kOkt+v/A3EMHiym1G2EJN0yl4SFV6q2ASFqzFjnkfnNv0NMEeRMdr
 Bjot9zME0XHjV7M/KJFrHvxTDdv5Rsq0kbeEX7CbmXbC1iu9tEcglwgZR0x0qJVUvKXn
 b3Vzhc9glvVS1JEocmbGv0N/xs0Ul2s7IIuXnAWTh9i7DuD9FXsdLcBnmhdv9sVwmrpu
 vjNuOfW4uqY4Q1AHqVTmFvc3zzJXuL0LxOr/cbpO0QkWQPe5/HKMo/yP7l7348twpoa5
 7FKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974634; x=1798579434;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
 b=d+1xjR1JTunGTfI/ENrhtENB6vPk2Tq4fGV9KzqDCGycQxwqGiF29PbYTrDfYx6E/i
 XqHQAXlQqCKI1+BtUh11NEt9GTuCSKmicHHemRMjFVXJ6KNqcTWlahzRkoj7XeBiVZbt
 QJCMA5niGGGe7q0/34RpB5K+9bUkSgyPZ/UAfL471MTFXWc4AHwh6kAEHAsLMgpSJPKO
 +FCvMaYQFeEXx7Ng8htrgs73OUWkYykQOuE1i7wu4HuUXZestxayYfeaUOoVZUhlZA0H
 LtLrW58iaMn/Ucw2uFEO1NxTI+mG3dolu8OQqcHeKcgsfb6yHr2c5RoW8/+ZhO8G8GwX
 GgGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEx8rdbzq5gGxY0BXs65MwEjN7Fah3KfsgK6Ri1e+4w2wnrq9jK9cEDL+Om0x6xJUyvwSBi84pxUrfbdAvIyNA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGJYf8H0c+Rd8WQLigI/uiv3j0CpDL1l2n/7YcB8wfu1xAzEZJn
 WiO/k4cZDNdYXlWkx0ud0V+LMe2Xwl7ILCKyklcF85if+6Pv4cahVYgG
X-Gm-Gg: AZFdTZegeZZVmG4JZvYjnwfhO1DrHUqiNdUTQI7YVOq9IgVao5LO6BqA4pB+HRFvqaq
 yC3rIBNkdMs39uW1PXDslAOD6YDm8Ljbco8p5i0+Mk0ZAk3Y0CDDT7Ahep470F+wfAfN5lcpWPW
 p4CWJiRrWugq2yQYTCam/tvFN7JOnxJNoCPnOtZ7Sws2egAjL0P1s4fybcTB6XfMf24aIlT0Ngp
 DwK5kZnviCQ4nAltIe2Ql2O/zGlNhuu3OQbH4bvV6NEjRfYy5GH7+zElcrK33KDhhtWSGg+dSkG
 txvXjnOmdnF/xmqbE4sKqY2N4YOAmtVMxX19tWrngVZ1EUZcnRbq2M72Cho5iTApyXeeSNuv62n
 7JEPhdg99Uedugqp2uJd865Nr98EETMwtkQQSo1NYuK09r9x0y7ik5icu2sz8yJ3ym0gXOhHFEp
 9BqQlD+CpprVS7HVSFlYt4frInNnBtQvdHqDv4VUEEYMp7kALlSXTSg5PHnL4eeq3ovjLwJ7gij
 ZaXtdn5CRjkYRxatbvfXbCJS0GVLME1SSA9od2/VGhT3vaJGMsdbO11kmez+/dqjvILCaqVk0tD
 PCCPk3dmRuJxXZio1eS2GDshr6ObIctgH4K8
X-Received: by 2002:a05:622a:8d19:b0:560:288f:baca with SMTP id
 d75a77b69052e-5608f3d4c3cmr47858431cf.8.1797974634491; 
 Tue, 22 Dec 2026 13:23:54 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9264c9049a1sm16296936d6.31.2026.12.22.13.23.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:23:52 -0500
Message-Id: <DNRKTBGM795L.2IUDG625IU1SR@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key
 insertion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-14-stani@google.com>
In-Reply-To: <20261216102331.1525250-14-stani@google.com>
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
> Add support for inserting TX keys into the SADB:
> - Introduce struct virtchnl2_insert_psp_key and
>   struct virtchnl2_psp_insert_keys_request.
> - Add the insert queue, a list of the TX keys to insert with their SPI
>   and key.
> - Implement idpf_send_insert_psp_keys(), called from the PSP work,
>   which inserts up to IDPF_PSP_INSERT_KEYS_MAX (101) queued TX keys
>   with one asynchronous request. A request that couldn't be sent puts
>   its keys back in the queue, they are sent again after a delay.
> - Implement its response callback idpf_psp_insert_keys_cb(): the CP
>   inserts the keys in request order and stops at the first failure,
>   the keys without a valid SA index in the reply are failed. The
>   callback queues the work again for the next request, so the work
>   doesn't wait for the insertion reply. The deletion request stays
>   synchronous: the next pass of the work waits for its reply. The
>   callback stops the insert request timer under insert_lock, so that it
>   can't stop the timer of the next request.
> - The keys are wiped once the request completed, the request buffer is
>   freed with kfree_sensitive() by idpf_send_mb_msg_kfree().
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  12 +-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 194 ++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   4 +
>  include/linux/net/intel/virtchnl2.h           |  35 ++++
>  6 files changed, 261 insertions(+), 1 deletion(-)
