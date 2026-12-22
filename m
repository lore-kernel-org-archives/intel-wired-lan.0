Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F27606A334
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 20:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=12EcRA3W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkWrZ5kA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CF5F4060F;
	Tue, 22 Dec 2026 20:57:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wbpjs3Ed2WRY; Tue, 22 Dec 2026 20:57:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B2C240619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797973027;
	b=QZJeopHsQb4a6ApUnm2vEFBomiTZb7PSkncBFk2s4Zzr7yf3k1d9duQmNAj4ZtLJzPZu
	 U3gcVA+hHPAS+KhKHbox7wXPhM9Q5NvII6wWmxhwK0VHLhPUD72STw2viot5IJSNURSdn
	 6atLtF0L/NSiy5BEl7ls9tR59RhU42gdZD7yc37PpJn4Cb68WxIAuCWWU/8rKqnCnKr9g
	 6xfM4LPrshMbhdgA/uRyIaJcTL4481sg3hVc2RyM097oeS6hXJfv1cxiHNgiQW+1ohaQ/
	 hjqDhTJ316tRjvTgPqpcMmWK1GLGQKvCr76sjvazRoLUU29WIk1yLk8nlT2bvEZcduQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797973027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
	b=rKJeqf79P7rOuBcA05tNLBc+sAOX006MHvQ/YJ++2zMLR9y+hnLSP62anzoIv5Gz59PD
	 B+FEkVTMA7oWzsV/ikp4uyBMIPBEFKU/wx3mm9SsDiqqcaRgE5mg0kT4PzVqgs7YIHZki
	 8GcPYEkvosWFeSlxqWRiL+Da1UHIPqW/Zwv7PIPQ+4GKkgV4ZHPDS5DUwDqcpF/DJhr4u
	 NDecX5Py3SNpxyJQ/SAUj0Nr1/zvwsvf/2cHf0J+6zDczavchLwyW/t0ds3W4oWczC4Gd
	 7Ojv0Dhan6KMlb883/a1TSnBRkK5h9DpOmEIIzezrx9Rdq5B+BHBCJReNRMoRKiab5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797973027;
	bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=12EcRA3WALMvohe49f0iVZpQmqvz4DyVedPbs2H7oYRAGetX5xBV0073ug186/Ciw
	 6SjZu4pMjWQOiZQ//f0fHj+6ffIrS7jLaXjooO4FWSyu2b4DTPnQhHQ/lImWWtQu0P
	 vi/1qWdrUhENaItxqnW417xYO34J3nR06aPv+tBSJv5v7bqAtLWrgoYGMF5ghvCCF0
	 zLCOc//9zQyPicDZbqOdGTRF4gO4xCu2HFbzj3jvWmXt2pHUGNv9wF992W4pNAz89f
	 4BtFmR1Q0gf790VnCup2K0L9S3oXxluW1Hhjhqrb3RH5w2d4mh/BmMuCJdjHeT5SS1
	 yfrEDXAXZkX7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B2C240619;
	Tue, 22 Dec 2026 20:57:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 31C6375
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:57:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0D72B6078F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E795b8IetfYZ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 20:57:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 337126071F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=OkWrZ5kA
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 337126071F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 20:57:04 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-9524f0aecfdso128883585a.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 12:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797973024; x=1798577824; darn=lists.osuosl.org;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
 b=OkWrZ5kA3L2D/+4Po87Wq0HMLBm3uGxUBkRP0odg/lzRPHVvI1d+7JbbW6egGwgGj7
 ET2WwFNNtkH0xBc3EstA5uxrc0UFtWUJALJrYy5PQRfhkvPYrDWNzaCDl6bVcCLb5NPY
 4Naon5rTD5dhxHBXVEoB2Vn1riHcAaNoCXs3idr0so2a/kZLs+zsU2dqVSNyVBJtKcU3
 0xWL/UgVznn4l8sMVFqarb+rqNcET/9lCHyIkp5+ZXhueKelXdqU2yxR+wJystuzBh5l
 bwrpBbV9Z7FfBW1ivTsq5D6jTdBLutSYdswM9kWX+bybl+Sr6YCJmEAiN76YNfI8zGNY
 +vsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797973024; x=1798577824;
 h=in-reply-to:references:from:subject:cc:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
 b=z3aBDyc2lCQi6a1goUF4yJxQc2RKueu9RrnAqN6zhXOkqJ/t5GmyCaHttPX2QB5Gby
 SV1PPNvy0FO59Pmo7XWIaTbo9+mHswGrP9jdAS1qeW/PQaePmEZeVNInIof+hZOj2dTK
 IUZepcHNvs8jf6/6Rr/N1g3zAmZ8+ln/gXQ8smjnBMpR9OJymIKGiyrK2lX2fjj5YmhQ
 EmTwo00v/joi7WpG5pybn1f387RFkNq+G6g0U30rZCAdjAKDPUx5D49KWsdicYuChw51
 QJ1RvJDX/6QiBObwQebBV50LrKBz4uugIURcrWh1vvYmiN4rPJcVeH+C1/NRjHSFKLg9
 NwXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF7wtim7s9YfqN/bEaZsLtPsfgZMWb6gvSf6q0Hnb3XSDHdwF60cME4UTNRxKATN3kqBmpIxnWjp52NzwqisOA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHDqNkxtwwJW6k3h9ZECbRdAfGMWFU8f5oJCDBBzdxQpsDlrB/o
 8jyFmyrTRGLfHi2mrIkORUkUGIrX2qT2zGw611GfWbjV0Fl/OFqK6e5V
X-Gm-Gg: AZFdTZeozaMvVUW/fgjCChmh1XA4QhqIJBKLu1IbepaESoN3qSw9KMrlxJxc+2Lq2K9
 15Qidjza9JaeRwvojIj0PctR7wca52UewkV+yX49U9bGu/ytoeRnOmQwLyrGvBYKKPQcbV4CLTa
 rd+W+R5wNOzbQMOuLbFtNQKYHFBFg2eeYFc5dYsSM1mVU8DkBX38VGSKd4syQYe0Hgd6YmDsN6E
 8yDHwygW353U/Cjs+QQ1ovbd7qkw5YMzEO8fbOSjm/DyfeatpEhF9MmJnFWtvMNsHRwxrHg4mxN
 8mQ4ULp43J8jP0qDarOGVahjUZhhG51Tfb79pE9ZDJJworDsxyX1udvf4SJZlcLf5o3BCH6RgYd
 dyTwi8I21DmOWO335FBUrhJeC/UpTEYW1ZrpkjnROacoqghnQeOpPYGISkelY77c3j7DKYMm3GJ
 CTA9YSvsnb0N+d/Ig5PFDWFoL697R2qzzx2GH20l81IYbkw86vHzZLUyO2E2h7T6qNSJqbbfL5v
 4azL7ez9YZmIBNM2+d0Yj9S8lcjUdIfZ894YbhPDpfVL7BhiUXAIT8fbRg3+jCitMpQ8DPKtkke
 uPoeo4Rn0doGAzCIp1thk7Fnmc4SV4ufhiGm
X-Received: by 2002:a05:620a:2a0c:b0:94b:fe90:86aa with SMTP id
 af79cd13be357-9562c2ecd41mr646276185a.14.1797973023374; 
 Tue, 22 Dec 2026 12:57:03 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95262f128dasm831457185a.31.2026.12.22.12.57.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 12:57:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:57:01 -0500
Message-Id: <DNRK8RHB8NI5.3VJ0SYQYR1LCD@gmail.com>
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
Subject: Re: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key
 rotation
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-9-stani@google.com>
In-Reply-To: <20261216102331.1525250-9-stani@google.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for PSP master key rotation:
> - Introduce VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST (563),
>   struct virtchnl2_psp_rotate_keygen_request/_response,
>   VIRTCHNL2_EVENT_PSP_ROTATE_KEY (4) and
>   struct virtchnl2_psp_rotation_event/_data.
> - Implement the key_rotate PSP device op with
>   idpf_psp_rotation_request(), which fails with -EOPNOTSUPP if
>   VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was not granted.
> - Make the PSP device generation follow the master key generation of
>   the CP. The CP owns the two master keys and also rotates them on its
>   own: a function may not even be allowed to request a rotation. It
>   reports the generation of the master key with each RX key and in its
>   reply to a rotation request. The PSP device generation advances when
>   that generation does, instead of only when the PSP core rotates, so
>   the generation of an association identifies the master key of its RX
>   key whoever rotated. It advances by one whatever the number of
>   rotations of the CP, as the PSP core only compares generations. The
>   RX path, in a later patch, reports for each packet the generation of
>   the master key that the key phase bit of its SPI selects: the
>   associations of a master key that the CP discarded stop matching.
> - The PSP core gives the generation to an association before the RX key
>   is allocated. If the CP rotated on its own since the last RX key, that
>   generation isn't the one of the new RX key: the allocation fails with
>   -EAGAIN, once, as the generation is updated for the next one. An RX
>   key of an older master key than the one already known is refused.
> - A rotation request that failed or timed out doesn't change the
>   generation, nor does one for which the CP doesn't report a newer
>   master key generation, which fails with -EIO. If the CP still rotated
>   after a timeout, the late reply is logged, and the rotation is handled
>   as one that the CP did on its own.
> - Handle VIRTCHNL2_EVENT_PSP_ROTATE_KEY in idpf_recv_event_msg() with
>   idpf_psp_rotation_event(), which logs the new master key generation.
>   The PSP core isn't told about the rotations it didn't request, like
>   in mlx5: the associations aren't marked stale and no notification is
>   sent. Document the limitation.
>

The lack of true support for external rotations in PSP core is a bit of
a gap here. The gen sync machinery should harden against the most
obvious exploits of getting bad data past the policy checks at the
sockets layer, but things like notifications for key rotations are still
needed for rekeying. Do you have any work planned to make this more
supported?

> Signed-off-by: Stan Iliev <stani@google.com>
> ---
