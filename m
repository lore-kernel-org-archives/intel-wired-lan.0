Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EDD606A680
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UD2cTLZR;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3643880A47;
	Wed,  9 Dec 2026 11:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TrJwsvYZRac; Wed,  9 Dec 2026 11:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96A8A809B3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814194;
	b=fCOMUNS9WIUn+8r80+RH/hnb4kotpIK4mUktiiGOT2CzAsT6ZQBqWfJ/Kpq3K+eYJXNX
	 uQHjzH0kn3K0bcxrK4Kypil7PN9qNt5tE5siz11einOv018bcGY5pwYiYB4BOHh57wA7O
	 9kitosOE/VyuL8kxr907X39Zzy82CAi+MNwFU/aI1mBhCmvNpXofRFPHUVhpQgdS7R0jw
	 v4MKbiMnb6g36c9fRvJPvsv+45cBkjws/MnkZuAr5Xw0mKV1BuJeazabGGMjJu5kF/ME1
	 5kz5pbCuqj2A5Dn1qVbJyA2+15HIKocGl79MT3EA5MCuMyFtXU75NX1ZRNmUCU9EUqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=K0iZsVWyMWYbPVMhCtWRyNKejnhkEp9tstJyn41hvMEQhYpAeCd1xrM3lGnYYs+kAtSd
	 phsJAR+IQ7gS6yq/u522QduEE8dfn/edjhjocHiFqTsm6AbP02Jev61n5yaD07DuTaY8h
	 hgWdba55x/HSua5DZhcu0oGyqdTl0em40sB71Q7uJtt8PRHtYLf19FxgDVx6gSTFawRBE
	 NWFqbQO3LoPHgazlyZZMV8n2r39RD7+FtWUpWq+LtTMAZ51gHWKrjLEjMESZ4S8AXdLNQ
	 LYnMc1wnqFgRUZyyqKwiSSn8IQvP6U9K3Io7ghMJVn+JVzO1NpWiiTzFGSgbRADpZcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796814194;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UD2cTLZRE/llU3h3ngL5qFViR6NvQgwmBsoBg094S+c1Llr9jzVQX6s6w1nqUQMX9
	 j16uCwy0cunBDM7AHfWuTgxkKWMefiSfi9rvNS2UUn7JawgymYt3pdRgeaq3UB+z2k
	 kSB5PwruunuYarknPeN/UcrTKv6Zspl59WLrT7m/ksjfqvmefnKxgUNBaaPsc1d0m2
	 C/gqqKQ46ynMI2rx7pfOrfiPReYG1JVUymMltc1RRp/gr/mD43LVyvDxf/i8liu483
	 fUkM8KGuNBmYCTzvZ+XpPFHbFwtijAEX+Qu3PNtafZMdMegWD3s4/IAIizraGEfLm3
	 ZHVg45MtN9ZyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96A8A809B3;
	Wed,  9 Dec 2026 11:03:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CCE6D9E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BEDEA40543
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6SEu0h1jxJh9 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 11:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C86A640478
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=pabeni@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C86A640478
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 11:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814190;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
 b=Z7e4AU4dXkvwvdNjmHi1FQ3hgu0jyWlqUgT8OE+Oa1q9v68RyNKFsA9zmcKkt08OLkg+Jl
 dsAxSD06soE9GtSXh0peNUjis67NR8qnqXGw9KCMsnfqj3Rg34Flplq/hn2l8nZLMIy+iH
 JvuP+ViI0AXiiY2qtWjI5Qgu1tdcWwY=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-VYl0PiZhNh6oDKMBqUgDNA-1; Wed, 9 Dec 2026 11:03:08 +0000
X-MC-Unique: VYl0PiZhNh6oDKMBqUgDNA-1
X-Mimecast-MFC-AGG-ID: VYl0PiZhNh6oDKMBqUgDNA_1796814187
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc0743d26bso6272295e9.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 03:03:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814187; x=1797418987;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
 b=AGnEigu0T+ntgTtWX+Ymw/gqSspnG4pE7ZoLcuOdXl77cM/T171eLNJldJFwZCrrz0
 NmhUt2KA6z3/T96rNPMJF+GBjq/nGJIShrVktTF6yCU6QIi2DaTBHrwE9a/5Awi2/nO7
 dljrxpxjlmKqTlxjDU/eLbF/2Wd2FZaa28o44BpA0B/VfGUa7cMMtIulWGY/YFO+gh+0
 2b7PnoU7ub0MteRZpLx2HSbxQDMP1bamYEwK4+bZiKbs4yZeDK5RUPPsfublNE7XDvb5
 94vAUhv3TBmD3kBv7li6umtjPN6GtTv0TnyU+Bm9mKyjW2NuLSisuqWJr56QvYm6E9Xb
 TG6A==
X-Gm-Message-State: APuU4Z8XDQqr1/+cYubFFRzHZu6gZBjS8f6nWqtekoWKO7/6Jvf8tIxD
 pJR+ne2vXiVLUgnh4QBaJfrggETn0rFZVUdND3/1VsQIy6rHEYUbZNPi7Hz8jYQrVIqQG+RwzcH
 2v+8lUDOiEHi2h3FSsyYubKsWr2zyztGza0uRzQ1wwqR8lwF8okw2VzVWa0ZUNxRFy2Rca74=
X-Gm-Gg: AZFdTZdZRIcrJSObGYwdIAl4JZ08c2iHGboF0jQIuoMwk/4BDRXHPt5in+C2lAnaAET
 zg0l8GzmS2TD2HSjf6YVwL4oJgTfefUEEmAAGTG9m2o6h4SRR8C5SUTT6cYWBaUWiKieQ52so/Y
 u+aVVqp5/hwAHNGOPHKIoswdMeRRkvUiFJ3p3Hflov4gDD5lw7cxukQGj3rriNvHO/VZrPXCOUW
 /5uD3Cy4IiyBmLnB8jR2NRItBxxAtl3Xg++TXzyPmTjtry1xkWCE9VxfFO6rSmDy+EkDJjVVGK8
 597Pca7oqZl75T2mBAJKnT3vLJIyo3sE9AER6j4vhBbtG5AmWrKNH4xgbowxsIjLL6soJ5GyxUN
 MLAzjYBsexXBRle+ji3x1+gpRwnEDA7HiFpumhZCLDEWOwyuJY8BGz8oK4ZhWARiBoyTvOw7Mmm
 ZCceMneZZDcak9suIZ4bFaoDaQfD6alkAgEzXs0ZMIjUU=
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id
 5b1f17b1804b1-4bc0ed2802emr46170575e9.9.1796814186853; 
 Wed, 09 Dec 2026 03:03:06 -0800 (PST)
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id
 5b1f17b1804b1-4bc0ed2802emr46170125e9.9.1796814186448; 
 Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e05c5fdeabsm4744692f8f.0.2026.12.09.03.03.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Message-ID: <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
Date: Wed, 9 Dec 2026 12:03:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com,
 Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 John Fastabend <john.fastabend@gmail.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Frederick Lawler <fred@cloudflare.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: abQfpJ-QfGqLs3aGgWUFOEPNLpAtTOjfg4u0D4gxVuw_1796814187
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 00:01, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> Leave xdp->data intact on the failure path so the helper can recycle
> the buffer; it clears the pointer afterward. On success, clear the
> pointer only after the skb has taken ownership of the buffer.
> 
> Observed on a real machine. Patch not yet tested on a real machine.
> 
> BUG: unable to handle page fault for address: ffc0e085fa000010
> PGD 0
> Oops: Oops: 0000 [#1] SMP NOPTI
> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
> PKRU: 55555554
> Call Trace:
>   <TASK>
>   ice_napi_poll+0xd6f/0xf10 [ice]
>   __napi_poll+0xbf/0x200
>   bpf_trampoline_6442499332+0x79/0x123
>   __napi_poll+0x5/0x200
>   net_rx_action+0x325/0x7c0
>   handle_softirqs+0xd3/0x270
>   run_ksoftirqd+0x25/0x30
>   smpboot_thread_fn+0xf3/0x220
>   kthread+0xfd/0x240
>   ret_from_fork+0x12e/0x190
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org # 6.18+
> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
As per recent process discussion, I'm taking this one directly
into the 'net' tree.

/P

