Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B82B606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 05:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GLjrcyqy;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gwj4fwSv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41120605EF;
	Mon, 30 Nov 2026 05:30:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xirc3PWzX0zb; Mon, 30 Nov 2026 05:30:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0033605F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796016632;
	b=Is/LPzUkyKBZWkyCv05fPS8qDkABagmC2yyiyj4aNHGsrtZTwadwdlJELR79NepXiM+s
	 F4EnqBHHjNWsTSoYFfIK03q6zcS29azLw+8lN/JU1IroxbW6NtD2VMmt/kbC+8ZIHj9qI
	 quKmpiWl0y/sPXirVnPOm6oWFPdvwBJRoTz8F3GH7CgBEfFiuUta6R5yymjC6QkfCfsd6
	 2NABTFHsBtWY+kC/+31tc5tEof7mEPFHX7qLddCPfu8jz/VY0mwzGaZF6EeCvp7rr7vv/
	 fR4gXOJsmDSqZmnl4eU9hDcgFchNo84ACPJ34uG+Ta1WvZU7I58wWdJky/ZGC+SmkHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796016632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZqdZwOhSWgDw1BfHYbl15zZCsZNCrEhq6yGVJLi+dqE=;
	b=iXyU0m58napAI0sdLUU7YUkbY6x24VHFf8d3caSusKYbNR5+StBSRZHRK3ZhShEhFPlR
	 lRYvNyiwa+cW2Nx/a1eXeJvOO7FK8by4G10n5vh3xrN1laDPFjGL0kdQEEVh6W1uDRTj9
	 xfyYroCjwRWN+ICsAOcH3J1LH3nqi1J7OoKbXwP/vbYF9Q/QOqg0dghTTzMPITmcptK4x
	 fkKQQhyw06o9q/1C7x7MEcWYdp4pIEMr1GUr6VziPMqtZDameuVJwMK6inuPKClzz6C8u
	 yr9srmtaUwgOF2IiaFfXGZ+v/Kp0qhhSnKx7ltA4EPN9T3uL8EjniI8XJ7VmKCbqFzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796016632;
	bh=ZqdZwOhSWgDw1BfHYbl15zZCsZNCrEhq6yGVJLi+dqE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GLjrcyqyDULX+OLCdZbSzeghhLnXIwbbzArZ6VSKVmjJ+pIDR5YsV4HYMqkP5ZQx3
	 B5NrCrY+73nKo4z3Q8KyUvxPhD5w30ZUJ8Z17auXrZ/qwFIRd6il0VcqvsvC9MAgo0
	 3aJ/4d0NPFkxN01ipRZbc0oth2+8ZQ2d2t+fcNgI1orDn/NWGPgyigN5iDm3Y2LJhq
	 18wa7Fq9OCuWOOk+5IdbwtiHhyIZEFaGASx+IqVMYXgmNsjZyg3keGMbGaYhFIThfO
	 uxiFp+K93MCdOhwhMkhHF1qbYf4WRgyvjUddMnAiGSKf5kNDrDQdNxdja5UydWzUHY
	 /aO7d7KDK+aDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0033605F3;
	Mon, 30 Nov 2026 05:30:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 237993D9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 05:30:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0CAA5400A7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 05:30:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RL6bpVnXobZd for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 05:30:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 12E2540099
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:7c80:54:3::133"
X-Greylist: delayed 1044 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 30 Nov 2026 05:30:29 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=infradead.org header.i=@infradead.org
 header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gwj4fwSv
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:7c80:54:3::133;
 helo=bombadil.infradead.org; envelope-from=rdunlap@infradead.org;
 receiver=<UNKNOWN> 
Received: from bombadil.infradead.org (bombadil.infradead.org
 [IPv6:2607:7c80:54:3::133])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 12E2540099
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 05:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
 Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
 Message-ID:Sender:Reply-To:Content-ID:Content-Description;
 bh=ZqdZwOhSWgDw1BfHYbl15zZCsZNCrEhq6yGVJLi+dqE=; b=gwj4fwSvmFLo6u7HHswvrCPJva
 Jfjk/xn3dsSAEn8nAEaUjMjqmY4QSLmaZe08E+1WAOAZ/yBvyVR77pDWZWUyAprNSjvXb2/wzc+Ph
 uOI6pERbGisbbh2J5koW/9YQa4gX/7qEFQjY5RCSGrRqS5j89tXCZVwWDgRN/VHFdoi5cV6iy2r2V
 xGLJ2aFMNvm2dYWFwxTARoPAy1f2jHWWTO7W4XTiw4QsK4UT/80OGhqyI6J8VPMBTcZPQFx0hUWY+
 ghcViIr2HH0VrIojjyJUSGRwsPtktXofGaY4zFAAUufjy707EFhGV7yUrpDwVfcL3xBqsnplRafhA
 3tBMZYSA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
 by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xXthH-00000003Fqz-1dMX; Mon, 30 Nov 2026 05:13:04 +0000
Message-ID: <c3ca578f-042d-4343-a87d-2e0456c65c86@infradead.org>
Date: Sun, 29 Nov 2026 21:13:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing
 regression
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com
References: <20261129114700.12614-1-emmaonana18@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261129114700.12614-1-emmaonana18@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 3:46 AM, Omokefe Emmanuel Onanaroghene wrote:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops their
> member names.
> 
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.
> 
> Add a regression test based on struct page_pool_params.
> 
> Reported-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
> Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
> Assisted-by: LLM
> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

WorksForMe. Thanks.

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>

> 
> ---
>  tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
>  tools/lib/python/kdoc/xforms_lists.py |  2 +-
>  tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
>  3 files changed, 41 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
> index 80d4245acd172..54b4b7bb32de4 100644
> --- a/tools/lib/python/kdoc/kdoc_parser.py
> +++ b/tools/lib/python/kdoc/kdoc_parser.py
> @@ -635,7 +635,9 @@ class KernelDoc:
>                  continue
>              if param_name.startswith("{unnamed_"):
>                  continue
> -            if param_name in self.entry.parameterlist:
> +            if param_name in self.entry.parameterlist or \
> +               any(actual.endswith('.' + param_name)
> +                   for actual in self.entry.parameterlist):
>                  continue
>  
>              hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
> diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
> index db23fb650ea85..a4c5b111d191f 100644
> --- a/tools/lib/python/kdoc/xforms_lists.py
> +++ b/tools/lib/python/kdoc/xforms_lists.py
> @@ -62,7 +62,7 @@ class CTransforms:
>          #
>          (CMatch("struct_group"), r"struct { \2+ };"),
>          (CMatch("struct_group_attr"), r"struct { \3+ };"),
> -        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
> +        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
>          (CMatch("__struct_group"), r"struct { \4+ };"),
>          (CMatch("context_lock_struct"), r"struct \1"),
>      ]
> diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
> index 4baa78ca02b3f..d31967262d639 100755
> --- a/tools/unittests/test_kdoc_parser.py
> +++ b/tools/unittests/test_kdoc_parser.py
> @@ -444,6 +444,43 @@ class TestContextLockStruct(GenerateKdocItem):
>          self.assertEqual(entries[0].name, "debugfs_cancellation")
>          self.assertEqual(entries[0].warnings, [])
>  
> +
> +class TestStructGroupTagged(GenerateKdocItem):
> +    def test_nested_struct_group_tagged_members(self):
> +        source = """
> +            /**
> +             * struct page_pool_params - page pool parameters
> +             * @fast: Fast path parameters.
> +             * @order: Order of pages.
> +             * @pool_size: Number of pages.
> +             * @slow: Slow path parameters.
> +             * @netdev: Net device pointer.
> +             * @queue_idx: Queue index.
> +             * @flags: Flags.
> +             */
> +            struct page_pool_params {
> +                struct_group_tagged(page_pool_params_fast, fast,
> +                                    unsigned int order;
> +                                    unsigned int pool_size;
> +                );
> +                struct_group_tagged(page_pool_params_slow, slow,
> +                                    struct net_device *netdev;
> +                                    unsigned int queue_idx;
> +                                    unsigned int flags;
> +                );
> +            };
> +        """
> +
> +        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
> +        patcher = patch('builtins.open', new_callable=mock_open,
> +                        read_data=dedent(source))
> +        with patcher:
> +            _, entries = kernel_doc.parse_kdoc()
> +
> +        self.assertEqual(len(entries), 1)
> +        self.assertEqual(entries[0].warnings, [])
> +
> +
>  #
>  # Class and logic to create dynamic tests from YAML
>  #
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

-- 
~Randy
