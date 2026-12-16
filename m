Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B71606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XcshaIL4;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KxjKc/j9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B007740E28;
	Wed, 16 Dec 2026 09:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qBHdQSdctKY4; Wed, 16 Dec 2026 09:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DEFA40E51
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414233;
	b=N7iJIdNt2G/Re2+2+YXAD5/Zz9MKCY0PCehaqgg+I7u6XL3KigZ7z9QDNPznTxxIKJUs
	 q4ImvaHuZfh9y8KoPJ+uZ76fhHPwzcpL3Yfveyu45Px2ew4OgDnoQBRDFDsfs5J1Qz3mQ
	 MJaoINtPqWyNCWadgwc0xEux4mmKSqD0pBFN7iycNTvqyM1rMqLaI4UN+E5hMozxGLrwo
	 EOYNVjMevGUGo7APRbjupJWGt4qh5LutNfs9uRClSnQ11trGqKdy6nJ45RdbfXuf+OkUU
	 lk6mvxvZLpBC9tUpNBAtp0pk3yt+s4/4IGtOKjbhEw4je9VHmb7ZuD41CAKEZsGnA5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
	b=QRTzrn5SxqrSyB0GCx0UG0ru6JAbqCJv/pxujzKAm/ctlr4kEjR5L4zrUnL82RRVNF8f
	 RB6BbIMq+xswdJvOmUVWD8rrtA3xfmO336wusHFdFMeENdBBcxv2if+INlkIfJ8PFBsTg
	 dXrr4Jsh6fAqT9lq7OfM38Ww1fD0fk+TD9xh3qZ3WlJ7ZLyrz/IjNhPMYQYf0ZWSxML5F
	 XuByV4cNT4/QZEEztCOdhNga5fwxqDjOSP0cE1UkHI/nUzwEmk1iW1q8sTuDBqB+T32Xf
	 SuMJTGa7w/GjTepj9U+ySV6PvV/bVtsWBZgQJ2u1Ohy6VbkuVvylHhRnvQLjKekvqOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414233;
	bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XcshaIL4yyxPMpdEj0fNQ2hP2Y8PgafpvHRjhs8Q2ImCtGryV2irKQgyJBAgxCbB7
	 Ad9MQIZy9rmqizSC7Dzhj4XCLnqpxoPsLfnAMQA98I8lqiiV2bzDsO5FmOnZuHV20d
	 R1QidjQDk9Je3tEdC0I//sGzVjeoNcWiXuyFsh3G/J81x3X8zR/Tjw0hMx12sFZPzn
	 cOrfwHJ8h/Tta08C36ajgSVvQPQkk2EwJ2hsXs4b8tqo/suT9sTvaEOwN/buN3l9Gx
	 zLgKAA39qH12SPODmxiYVjRDsYxuccPHj25pKF+QksVry2F0BbyWFfZloc/RDcvfqE
	 gFo7zhVeqStXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DEFA40E51;
	Wed, 16 Dec 2026 09:43:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C221C111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:43:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2B6D40677
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5mT8tVb4ABOM for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 133144009B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=KxjKc/j9
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 133144009B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:43:50 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f146d5607aso50375ad.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797414230; x=1798019030; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
 b=KxjKc/j9+PXyOBKL6qL9MQAIUOMP15mnXNTqPYTupYGFxhb4wSgDupyw8W0LPgWiL/
 qqANDbrPTyTOZJK9j5vB66oJDDJ7o5uK3wCFyKKyXO5F7J1AvsMAs206QkHkK6xLR5Y1
 JRgkl8nXA1LkP+gW+hAjzag9QJCS4TIVFrufShd1oiV4iz5y0lEpQxxyW3nsb8y/HkKT
 iCFs9GzaHIiiJBctSS90v/KCr8Zcj3NSOEhpYxW+ra6ZMM87Uz+Ajw4wrJjsm/jET0SM
 G16yoDdvsestyWmxSwr8Ltb6d7n9rUOlGzAXBn4BA8Re4qJxaXCZYaV2+tyRXXNe5rqY
 9Tkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414230; x=1798019030;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
 b=GxpqAgfRqson0vrbxq5mmD8//FB8axuetiviRL/a29/EjEAilPLTdnF7RzKwRa1S00
 jaWBhUo3uqN/XbGEDA6B/tv37cGJvZqXRV+6T+t239QbKjL/nxlaMGRqBMHrUd0VLsKP
 ZyZWJn49bn4rYB9rIzPCE5bd5/Q33Mbv+XJwf1G26vjNEuWzrOxC+BQaNKQqLbBN9WyB
 8l9VyeeitrHni7Ec7WCeuv0Yl1c35kkDvXvXatyTK4nmgqXFkEKgaX6FYqHe1rJtJEhN
 +rRRibWeRGoMDmAUB6B4UZl90+ld5+aPt4FouIjHezftEd3cSKvP/fy0CCjKmPYqTZMh
 en/Q==
X-Gm-Message-State: AB4q+uELqOKceLbrIxHKoRcvwj9/gkpvMpAcHnUKD6P51aJYU61GOk1m
 YFugKVjvt9dUYgJj8ncqti73i2GQR1CutjKM6hvFeqz5zQzDp3+xZkcAlga3pLeYoaCmJmVy7HJ
 DfBhNXVG7oxKPm+7vlWyv6/O5dUk6yG1iXShE5vFn
X-Gm-Gg: AZFdTZcduEbOYIdMn+CwSp5hRRHM397EFJZBfrPsAaecrxHUenEJ9gTU8460/vaSdIH
 0dL3thcUcE6mLevYfwlR+FLtSIK+kVVwWlg1LKmdiC6hBG2bvKgPaH3nvCkkCTJm/9bN8nutg62
 HZ3CQZe6LvPRaLpXqg6BoPFuy+7Pan0r8AZBybUj8YxIjD1c1d1dkBkMSkl6UsBK7ZP7FGGiqiJ
 hnj8vnPUKucaXH66ENl+fRu2tY519tN3paZdyW4mFkaoCpLxhP3kSpSk4mBO4gwd2wdrkg4TMMw
 8u9X8Qd+n/+wYtF1eyn5edmfnDIFP3GF0AaAUNvG01ydmV4DizU86fSzg8b74cv1j8TqiXk0StZ
 Mnle+VuG987tyoMTmV0FRzZos2YRlmMFu0NplN291AnZ/aJLttAGOSO/gzlB+bX9lOLhE0XluZK
 mx2m2RCseTJBvijqtuAA==
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2577545ad.6.1797414229385; Wed, 16 Dec 2026
 01:43:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-13-stani@google.com>
 <sashiko-outbox-221490@kernel.org>
In-Reply-To: <sashiko-outbox-221490@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:43:38 -0500
X-Gm-Features: Aa3M54qmROjOItY9_kmWMVWhEKQxRKzeG5xJA-7bnn7Ce8ppGZBde63nYvsrASU
Message-ID: <CAMGmCKcf9ns5PuCSrO+5fycuojRzK=DPmuo55ks_tScN9SBKoA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 12/15] idpf: psp: add support for psp tx key
 deletion
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Can idpf_psp_recv_late_reply() read adapter->psp.keys_lost before
> idpf_send_delete_psp_keys() adds the timed-out request's keys to it?

Yes, thanks. The SA indexes deleted by such a reply were also never
given back to the SADB accounting, until the next core init. In v2, the
SA indexes a late deletion reply reports deleted are moved from
keys_lost to keys_removed at once, up to the ones counted as lost, and
the rest is held back while a deletion request is in flight: it is
counted once the request timed out, after its SA indexes were counted
as lost, and discarded if the request got its own reply. All of it is
done under del_lock, which also serializes it with the reset of the
counters on core init.

Stan
